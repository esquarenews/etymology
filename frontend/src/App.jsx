import { useEffect, useMemo, useRef, useState } from "react";
import { Canvas, useFrame, useLoader, useThree } from "@react-three/fiber";
import { Line } from "@react-three/drei";
import { AnimatePresence, motion } from "framer-motion";
import { TextureLoader } from "three";
import "./App.css";

const API_BASE = import.meta.env.VITE_API_BASE || "http://localhost:3000";

const PALETTE = {
  vermillion: "#c7472b",
  indigo: "#2e3a59",
  jade: "#2f6f5e",
  umber: "#6b4a3a",
  cobalt: "#2c5aa0",
};

const MAP_WIDTH = 14;
const MAP_HEIGHT = 7;

const FALLBACK_TIMELINE = [
  {
    step: 1,
    language: "Modern English",
    place: "London, England",
    period: "1500-present",
    pronunciation: "modern",
    lat: 51.5074,
    lng: -0.1278,
    color_key: "vermillion",
  },
  {
    step: 2,
    language: "Old English",
    place: "Winchester, England",
    period: "500-1100",
    pronunciation: "reconstructed",
    lat: 51.0632,
    lng: -1.308,
    color_key: "indigo",
  },
  {
    step: 3,
    language: "Proto-Germanic",
    place: "Jutland, Denmark",
    period: "-500-200",
    pronunciation: "reconstructed",
    lat: 56.2639,
    lng: 9.5018,
    color_key: "jade",
  },
  {
    step: 4,
    language: "Proto-Indo-European",
    place: "Pontic-Caspian steppe",
    period: "-4500--2500",
    pronunciation: "reconstructed",
    lat: 48.0,
    lng: 45.0,
    color_key: "umber",
  },
];

function mapToPlane(lat, lng) {
  const x = (lng + 180) / 360;
  const y = (lat + 90) / 180;
  return [(x - 0.5) * MAP_WIDTH, (y - 0.5) * MAP_HEIGHT, 0];
}

function Segment({ start, end, color, active }) {
  const ref = useRef();

  useFrame((_, delta) => {
    if (active && ref.current) {
      ref.current.material.dashOffset -= delta * 0.7;
    }
  });

  return (
    <Line
      ref={ref}
      points={[start, end]}
      color={color}
      lineWidth={1.5}
      dashed={active}
      dashSize={0.25}
      gapSize={0.18}
      transparent
      opacity={active ? 0.9 : 0.6}
    />
  );
}

function Traveler({ start, end, color, active }) {
  const ref = useRef();

  useFrame(({ clock }) => {
    if (!active || !ref.current) return;
    const progress = (clock.elapsedTime * 0.35) % 1;
    const x = start[0] + (end[0] - start[0]) * progress;
    const y = start[1] + (end[1] - start[1]) * progress;
    const angle = Math.atan2(end[1] - start[1], end[0] - start[0]);
    ref.current.position.set(x, y, 0.02);
    ref.current.rotation.set(0, 0, angle - Math.PI / 2);
  });

  if (!active) return null;

  return (
    <mesh ref={ref}>
      <coneGeometry args={[0.08, 0.22, 8]} />
      <meshBasicMaterial color={color} />
    </mesh>
  );
}

function Pin({ position, color, active, dimmed, highlighted, onHover }) {
  const ref = useRef();

  useFrame(({ clock }) => {
    if (ref.current) {
      const pulse = active ? 1 + Math.sin(clock.elapsedTime * 4) * 0.18 : 1;
      ref.current.scale.set(pulse, pulse, pulse);
    }
  });

  return (
    <group position={position}>
      <mesh
        ref={ref}
        onPointerOver={onHover}
        onPointerOut={onHover}
        scale={highlighted ? 1.25 : 1}
      >
        <circleGeometry args={[0.055, 24]} />
        <meshBasicMaterial
          color={color}
          transparent
          opacity={dimmed ? 0.35 : 1}
        />
      </mesh>
    </group>
  );
}

function MapPlane() {
  const texture = useLoader(TextureLoader, "/world-map.svg");
  const { camera, size } = useThree();

  useEffect(() => {
    camera.zoom = size.height / MAP_HEIGHT;
    camera.updateProjectionMatrix();
  }, [camera, size]);

  return (
    <mesh position={[0, 0, -0.05]}>
      <planeGeometry args={[MAP_WIDTH, MAP_HEIGHT]} />
      <meshBasicMaterial map={texture} transparent opacity={0.85} />
    </mesh>
  );
}

function MapScene({ timeline, activeStep, hoveredStep, setHoveredStep }) {
  const points = useMemo(
    () => timeline.map((item) => mapToPlane(item.lat, item.lng)),
    [timeline]
  );

  return (
    <>
      <ambientLight intensity={0.85} />
      <MapPlane />
      {points.map((point, index) => {
        if (index === 0) return null;
        const active = activeStep === index + 1;
        const visible = activeStep >= index + 1;
        if (!visible) return null;
        const color = PALETTE[timeline[index].color_key] || "#c7472b";
        return (
          <group key={`segment-${index}`}>
            <Segment
              start={points[index - 1]}
              end={point}
              color={color}
              active={active}
            />
            <Traveler
              start={points[index - 1]}
              end={point}
              color={color}
              active={active}
            />
          </group>
        );
      })}
      {points.map((point, index) => {
        const step = index + 1;
        const visible = activeStep >= step;
        if (!visible) return null;
        const color = PALETTE[timeline[index].color_key] || "#c7472b";
        return (
          <Pin
            key={`pin-${step}`}
            position={point}
            color={color}
            active={activeStep === step}
            dimmed={activeStep > step && hoveredStep !== step}
            highlighted={hoveredStep === step}
            onHover={(event) => {
              event.stopPropagation();
              setHoveredStep((prev) => (prev === step ? null : step));
            }}
          />
        );
      })}
    </>
  );
}

function App() {
  const [word, setWord] = useState("");
  const [data, setData] = useState(null);
  const [status, setStatus] = useState("idle");
  const [error, setError] = useState("");
  const [activeStep, setActiveStep] = useState(0);
  const [hoveredStep, setHoveredStep] = useState(null);
  const mapScrollRef = useRef(null);

  const timeline = useMemo(() => {
    const items = data?.timeline?.length ? data.timeline : FALLBACK_TIMELINE;
    const clusterCount = {};
    return items.map((item) => {
      const key = `${item.lat.toFixed(2)},${item.lng.toFixed(2)}`;
      const index = clusterCount[key] || 0;
      clusterCount[key] = index + 1;
      return { ...item, clusterIndex: index };
    });
  }, [data]);

  useEffect(() => {
    if (!timeline.length) return;
    setActiveStep(1);
    const interval = setInterval(() => {
      setActiveStep((prev) => {
        if (prev >= timeline.length) return prev;
        return prev + 1;
      });
    }, 1800);
    return () => clearInterval(interval);
  }, [timeline]);

  useEffect(() => {
    const container = mapScrollRef.current;
    if (!container) return;
    const targetLon = 10;
    const ratio = (targetLon + 180) / 360;
    const scrollLeft = container.scrollWidth * ratio - container.clientWidth / 2;
    container.scrollLeft = Math.max(0, scrollLeft);
  }, []);

  const fetchEtymology = async (event) => {
    event.preventDefault();
    const cleaned = word.trim();
    if (!cleaned) return;

    setStatus("loading");
    setError("");
    setActiveStep(0);

    try {
      const response = await fetch(
        `${API_BASE}/api/etymology?word=${encodeURIComponent(cleaned)}`
      );
      if (!response.ok) {
        throw new Error("Unable to fetch etymology");
      }
      const payload = await response.json();
      setData(payload);
      setStatus("ready");
    } catch (err) {
      setStatus("error");
      setError(err.message || "Unable to fetch etymology");
    }
  };

  return (
    <div className="app">
      <aside className="panel left">
        <div className="brand">
          <span className="brand__mark">etumologia</span>
          <span className="brand__hint">living word atlas</span>
        </div>
        <form className="word-form" onSubmit={fetchEtymology}>
          <label htmlFor="word" className="word-form__label">
            Enter a word
          </label>
          <div className="word-form__row">
            <input
              id="word"
              type="text"
              value={word}
              onChange={(event) => setWord(event.target.value)}
              placeholder="wander, hush, glass"
            />
            <button type="submit" disabled={status === "loading"}>
              Trace
            </button>
          </div>
          {status === "loading" && <p className="status">Tracing origin...</p>}
          {status === "error" && <p className="status error">{error}</p>}
        </form>

        <div className="origin-card">
          <div className="origin-card__title">Origin</div>
          <p>
            {data?.origin ||
              "Enter a word to reveal its layered origin. The trace will translate scholarly notes into a clear narrative path."}
          </p>
          <div className="origin-card__meta">
            {data?.word && <span>Source: Wiktionary</span>}
            {data?.source && (
              <a href={data.source} target="_blank" rel="noreferrer">
                View entry
              </a>
            )}
          </div>
        </div>
      </aside>

      <section className="panel right">
        <div className="map-frame">
          <div className="map-background" />
          <div className="map-scroll" ref={mapScrollRef}>
            <div className="map-scroll__inner">
              <Canvas className="map-canvas" orthographic camera={{ position: [0, 0, 5] }}>
                <MapScene
                  timeline={timeline}
                  activeStep={activeStep}
                  hoveredStep={hoveredStep}
                  setHoveredStep={setHoveredStep}
                />
              </Canvas>
            </div>
          </div>
          <div className="map-overlay">
            <AnimatePresence>
              {timeline.slice(0, activeStep).map((item) => (
                <motion.div
                  key={`${item.language}-${item.step}`}
                  className="time-card"
                  style={{
                    "--accent": PALETTE[item.color_key] || "#c7472b",
                    marginTop: `${item.clusterIndex * 10}px`,
                  }}
                  onMouseEnter={() => setHoveredStep(item.step)}
                  onMouseLeave={() => setHoveredStep(null)}
                  initial={{ opacity: 0, y: 20 }}
                  animate={{
                    opacity: 1,
                    y: 0,
                    x: hoveredStep === item.step ? -10 : 0,
                    y: hoveredStep === item.step ? -4 : 0,
                    boxShadow:
                      hoveredStep === item.step
                        ? "0 18px 30px rgba(38, 42, 54, 0.2)"
                        : "0 10px 22px rgba(38, 42, 54, 0.12)",
                  }}
                  exit={{ opacity: 0 }}
                  transition={{ duration: 0.4 }}
                >
                  <div className="time-card__step">Step {item.step}</div>
                  <div className="time-card__title">{item.language}</div>
                  <div className="time-card__detail">
                    {(item.forms && item.forms[0]) || data?.word || "unknown"}
                  </div>
                  <div className="time-card__detail">{item.place}</div>
                  <div className="time-card__detail">{item.period}</div>
                  {item.notes && (
                    <div className="time-card__detail">{item.notes}</div>
                  )}
                  {item.related && (
                    <div className="time-card__detail">{item.related}</div>
                  )}
                  <div className="time-card__detail">
                    Pronunciation: {item.pronunciation}
                  </div>
                </motion.div>
              ))}
            </AnimatePresence>
          </div>
        </div>
        <div className="legend">
          <span className="legend__label">Path back through time</span>
          <span className="legend__hint">
            Pins share color when locations overlap.
          </span>
        </div>
      </section>
    </div>
  );
}

export default App;
