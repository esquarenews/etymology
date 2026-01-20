# etumologia

Word origin explorer with an animated map timeline.

## Requirements

- Ruby 3.4.7 (rbenv)
- Node.js 20+ recommended (Node 19 will warn but should run)

## Setup

Backend:

```bash
bundle install
rails server
```

Frontend:

```bash
cd frontend
npm install
npm run dev
```

The frontend expects the Rails API at `http://localhost:3000`.

## Map artwork

Place the provided Japanese-aesthetic map image at `frontend/public/map.png` to replace the placeholder texture.

## API

`GET /api/etymology?word=example`

Returns:

```json
{
  "word": "example",
  "origin": "...",
  "timeline": [
    {
      "step": 1,
      "language": "Modern English",
      "place": "London, England",
      "period": "1500-present",
      "pronunciation": "...",
      "lat": 51.5074,
      "lng": -0.1278,
      "color_key": "vermillion"
    }
  ],
  "source": "https://en.wiktionary.org/wiki/example"
}
```
