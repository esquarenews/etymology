import { useEffect, useMemo, useRef, useState } from "react";
import { Canvas, useFrame } from "@react-three/fiber";
import { Line } from "@react-three/drei";
import { AnimatePresence, motion } from "framer-motion";
import "./App.css";

const API_BASE = import.meta.env.VITE_API_BASE || "http://localhost:3000";

const PALETTE = {
  vermillion: "#c7472b",
  indigo: "#2e3a59",
  jade: "#2f6f5e",
  umber: "#6b4a3a",
  cobalt: "#2c5aa0",
};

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

function WorldMap() {
  return (
    <svg className="map-world" viewBox="0 0 1000 500" aria-hidden="true">
      <path
        d="M80 120l70-40 90 20 40 60-30 50-70 30-80-10-40-60z"
        className="map-world__land"
      />
      <path
        d="M280 260l60-40 80 30 20 70-40 50-90 10-40-60z"
        className="map-world__land"
      />
      <path
        d="M420 120l120-40 120 20 100 30-20 60-140 30-160-20-40-40z"
        className="map-world__land"
      />
      <path
        d="M560 230l80-20 60 30 10 60-60 50-80-20-20-60z"
        className="map-world__land"
      />
      <path
        d="M700 140l80-30 90 20 30 60-40 40-100 20-70-30-20-50z"
        className="map-world__land"
      />
      <path
        d="M820 250l50-20 50 20 10 50-40 40-60-10-20-50z"
        className="map-world__land"
      />
      <path
        d="M460 320l90-30 120 20 60 60-30 70-120 20-90-30-40-70z"
        className="map-world__land"
      />
      <path
        d="M130 320l50-20 60 20 20 50-40 50-60 10-40-30-10-50z"
        className="map-world__land"
      />
    </svg>
  );
}

function mapToPlane(lat, lng) {
  const x = (lng + 180) / 360;
  const y = (lat + 90) / 180;
  return [(x - 0.5) * 9, (y - 0.5) * 5, 0];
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

function Pin({ position, color, active, dimmed }) {
  const ref = useRef();

  useFrame(({ clock }) => {
    if (ref.current) {
      const pulse = active ? 1 + Math.sin(clock.elapsedTime * 4) * 0.18 : 1;
      ref.current.scale.set(pulse, pulse, pulse);
    }
  });

  return (
    <group position={position}>
      <mesh ref={ref}>
        <sphereGeometry args={[0.09, 16, 16]} />
        <meshBasicMaterial color={color} transparent opacity={dimmed ? 0.45 : 1} />
      </mesh>
      <mesh position={[0, -0.16, 0]}>
        <coneGeometry args={[0.05, 0.16, 12]} />
        <meshBasicMaterial color={color} transparent opacity={dimmed ? 0.45 : 0.9} />
      </mesh>
    </group>
  );
}

function MapScene({ timeline, activeStep }) {
  const points = useMemo(
    () => timeline.map((item) => mapToPlane(item.lat, item.lng)),
    [timeline]
  );

  return (
    <>
      <ambientLight intensity={0.85} />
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
            dimmed={activeStep > step}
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
          <WorldMap />
          <Canvas
            className="map-canvas"
            orthographic
            camera={{ position: [0, 0, 5], zoom: 120 }}
          >
            <MapScene timeline={timeline} activeStep={activeStep} />
          </Canvas>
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
                  initial={{ opacity: 0, y: 20 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0 }}
                  transition={{ duration: 0.4 }}
                >
                  <div className="time-card__step">Step {item.step}</div>
                  <div className="time-card__title">{item.language}</div>
                  <div className="time-card__detail">
                    Forms: {(item.forms && item.forms.join(", ")) || data?.word || "unknown"}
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
