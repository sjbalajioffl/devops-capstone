def test_home(tmp_path, monkeypatch):
    monkeypatch.setenv("DATA_DIR", str(tmp_path))

    from app import app

    client = app.test_client()
    response = client.get("/")

    assert response.status_code == 200
    assert b"Visits: 1" in response.data
