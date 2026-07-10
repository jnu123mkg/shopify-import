<!DOCTYPE html>
<html>

<head>
    <title>Shopify Import</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

    <div class="container mt-5">

        <h2>Shopify Import Dashboard</h2>



        <div class="row mt-4">

            <div class="col-md-3 mb-3">
                <div class="card shadow-sm p-3">
                    <h5>Import Products</h5>
                    <a href="{{ route('upload') }}" class="btn btn-success">
                        Upload CSV
                    </a>
                </div>
            </div>

            <div class="col-md-1">
                <div class="card text-center">
                    <div class="card-body">
                        <h6>Total</h6>
                        <h3>{{ $summary['total'] }}</h3>
                    </div>
                </div>
            </div>

            <div class="col-md-2">
                <div class="card text-center">
                    <div class="card-body">
                        <h6>Pending</h6>
                        <h3 class="text-secondary">{{ $summary['pending'] }}</h3>
                    </div>
                </div>
            </div>

            <div class="col-md-2">
                <div class="card text-center">
                    <div class="card-body">
                        <h6>Processing</h6>
                        <h3 class="text-warning">{{ $summary['processing'] }}</h3>
                    </div>
                </div>
            </div>

            <div class="col-md-2">
                <div class="card text-center">
                    <div class="card-body">
                        <h6>Success</h6>
                        <h3 class="text-success">{{ $summary['success'] }}</h3>
                    </div>
                </div>
            </div>

            <div class="col-md-2">
                <div class="card text-center">
                    <div class="card-body">
                        <h6>Failed</h6>
                        <h3 class="text-danger">{{ $summary['failed'] }}</h3>
                    </div>
                </div>
            </div>

        </div>

    </div>

    <div class="container mt-5">

        <table class="table table-bordered">

            <thead>

                <tr>

                    <th>#</th>

                    <th>Upload ID</th>

                    <th>Title</th>

                    <th>SKU</th>

                    <th>Status</th>
                    <th>Shopify ID</th>
                    <th>Error</th>



                </tr>

            </thead>

            <tbody>

                @foreach($products as $key => $product)

                <tr>
                    <td>{{ (isset($_GET['page']) ? ($_GET['page'] - 1) * 10 : 0) + $key + 1 }}</td>
                    
                    <td>{{ $product->upload->id }}</td>

                    <td>{{ $product->title }}</td>

                    <td>{{ $product->variant_sku }}</td>

                    <td>

                        @if($product->status=='pending')

                        <span class="badge bg-secondary">Pending</span>

                        @elseif($product->status=='processing')

                        <span class="badge bg-warning">Processing</span>

                        @elseif($product->status=='success')

                        <span class="badge bg-success">Successful</span>

                        @else

                        <span class="badge bg-danger">Failed</span>

                        @endif

                    </td>
                    <td>{{ $product->shopify_product_id }}</td>
                    <td>{{ $product->error_message }}</td>



                </tr>

                @endforeach

            </tbody>

        </table>

        {{ $products->links() }}

    </div>

</body>

</html>