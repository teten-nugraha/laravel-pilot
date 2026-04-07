<!DOCTYPE html>
<html>
<head>
    <title>Gallery</title>
    <style>
        .grid {
            display: flex;
            flex-wrap: wrap;
            gap: 16px;
        }
        .card {
            width: 200px;
        }
        img {
            width: 100%;
            border-radius: 8px;
        }
    </style>
</head>
<body>

<h1>Image Gallery</h1>

<div class="grid">
        <div class="card">
            <img src="{{ asset('storage/' . $images) }}" alt="image">
        </div>
</div>

</body>
</html>