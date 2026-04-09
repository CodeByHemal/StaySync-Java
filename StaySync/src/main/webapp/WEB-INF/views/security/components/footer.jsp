
	</div>
	<!-- row -->
</div>
<!-- container -->

<footer class="text-center py-3 bg-white border-top"> © 2024
	StaySync Management Solutions </footer>

<!-- Bootstrap JS -->
<c:if test="${not empty message}">
    
    <div class="position-fixed top-0 end-0 p-3" style="z-index: 9999">

        <div id="liveToast"
             class="toast align-items-center text-white border-0 
             ${type == 'success' ? 'bg-success' : 'bg-danger'}"
             role="alert">

            <div class="d-flex">
                <div class="toast-body">
                    ${message}
                </div>
                <button type="button" 
                        class="btn-close btn-close-white me-2 m-auto" 
                        data-bs-dismiss="toast">
                </button>
            </div>

        </div>

    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var toast = new bootstrap.Toast(document.getElementById('liveToast'), {
                delay: 3000
            });
            toast.show();
        });
    </script>

</c:if>
<!-- Bootstrap JS -->
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
