


                    <div class="col-sm-12 col-xl-6 mx-auto mt-5">
                        <div class="bg-secondary rounded h-100 p-4">
                            <h6 class="mb-4">Add Product</h6>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="productId"
                                    placeholder="10 digit Product Code">
                                <label for="productId">Product ID</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="productName"
                                    placeholder="Enter your Name">
                                <label for="productName">Product Name</label>
                            </div>
                            <div class="form-floating mb-3">
                                
                                 
                                 <select class="form-select" id="productType"
                                    aria-label="Floating label select example">
                                    <option value="">Select Product Type</option>
                                    <option value="switch_gear">Switch Gear</option>
                                    <option value="fuse">Fuse</option>
                                    <option value="capacitor">Capacitor</option>
                                    <option value="resistor">Resistor</option>
                                </select>
                                <label for="productType">Product Type</label>
                            </div>
                            <div class="form-floating mb-3">
                                <select class="form-select" id="testType"
                                    aria-label="Floating label select example">
                                    <option value="">Select Test Type</option>
                                    <option value="voltage">Voltage Test</option>
                                    <option value="current">Current Test</option>
                                    <option value="Load Test">Short circuit test</option>
                                    <option value="Load Test">Capicity Test</option>
                                    <option value="resistance">Resistance Test</option>
                                    <option value="insulation">Insulation Test</option>
                                    <option value="load">Load Test</option>
                                    <option value="leakage">Leakage Test</option>
                                </select>
                                <label for="testType">Test Type</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input type="date" class="form-control" id="testDate">
                                <label for="testDate">Select Test Date</label>
                            </div>
                            <button type="button" class="btn btn-light m-2 mt-3">Submit</button>
                        </div>
                    </div>