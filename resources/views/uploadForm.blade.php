<!DOCTYPE html>
<html>

<head>
    <title>CSV Upload</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

</head>

<body>

    <div class="container mt-5">

        @if($errors->any())
        <div class="alert alert-danger">
            <ul>
                @foreach($errors->all() as $error)
                <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
        @endif

        @if(session('success'))

        <div class="alert alert-success">
            {{ session('success') }}
        </div>

        @endif


        @if(session('error'))

        <div class="alert alert-danger">
            {{ session('error') }}
        </div>

        @endif

        <h3>Import Products CSV</h3>


        <form action="/upload" method="POST" enctype="multipart/form-data">

            @csrf


            <div class="mb-3">

                <label>CSV File</label>

                <input
                    type="file"
                    name="file"
                    class="form-control"
                    accept=".csv,.xlsx"
                    required>

            </div>


            <button class="btn btn-primary">
                Upload
            </button>
            <a href="{{ route('dashboard') }}" class="btn btn-secondary">
                Back to Dashboard</a>


        </form>


    </div>

    

</body>

</html>