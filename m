Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855155;
	b=HzysHR+DPGggedgsyY+p0C/eonKmfWw87q82XJrhNpNBXqBd7VCFqNe+vJYc7eLzMxwY
	 YcjY4VNnB0eA0MGJPFQf1s3jc/AgSqjcIrGHmQ+czb48P5V/XTpIrntL3E8YHXWNBuSj/
	 0SAfMM7Cv+hzmWhgGNlIroG4aWVhg3QJoi67bXqQRc1xStG462zLWhOvUTlFXfca2VHAY
	 JpO3vSwk3agzzEM6TKKzKbJsQcWK8aKlOofHBokqZMidUvsVCcN9c5x4YuwfpPN8vxTin
	 Uv9yDXtUmDaqk7+Fq0B0NeS5OVHkvqtmP76ViBggZvrjg8XooYgQj2glyKkn5t/JPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855155;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=oxt/6SyVjVXILtGEVa7lga+Q69dK5UByACb8U/q87ik=;
	b=ZXxT5IPzXpSUu+TBPRAwGoi/G/2A6P3+qhJhfID1VoUUpL6wpKN79ooGVoO+qm8s44qP
	 3E/fstOkwIW2fTBpSNe01V+kOs32oLVS0monDbgX3MUH7+alJx9J9UYSUSukmfUKE0W1M
	 ti4cVuftXDD/VVZ5TBLnRkxfG7iPEVlxAn2aKw5yrV9aP+/3+/iomdrkAg230dKZbF9Jx
	 BQD7CjSR7Z+NiUmSestszIuJF5ShX+8dRVcpmzkcsoPfYeSVJU1oJerDpp4iDL/A4V+Bs
	 iw1SMBBiOfo+a8OZgupiWVt3aLSZZ7DFDEaSMxwCZhRIoduxIu3qW9SBWiEIScz7g0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kT8jSKrT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794D5606A337
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794D5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kT8jSKrT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797855154; x=1829391154;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=uVJXhPD8I7DlEULMcPf5yXzM2aajI3TV6kMj8NWNQjU=;
  b=kT8jSKrTXstTPSvpkKpqC90xzRjZ3hBX9IF3fCWz0ziSiwLUFaahTWlY
   Q9X9kJUPo14ZX9h/G9yXqHofcS31jXOv+3WgSxFoyVOlcKEgvs4jHQMN7
   a0VAa0yWaF5btZNXoBvXWOygInAROlS4pKYyySo82ofb5b9oDhCDf3lU1
   6baALrNoaZfhqDvKoKk15ZaOus/Gv3rUlAaXW33dPsGMMLuMh9AY/yDpZ
   /EAYX7JfZideYN5RqLD21eJn86pcUvtxejvjn+5NPgDwVFCn4GoQlJ0/r
   QQonu3BwLPQ3s+W3hJvNditRpzsZxxkXvtv01L+s11/uTO8dRKLHFg4/b
   g==;
X-CSE-ConnectionGUID: Oap/ww3hRC+dU2N0kWVSRQ==
X-CSE-MsgGUID: OS7pSLEcT/SY0oig7JwgPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="214207"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="214207"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:12:34 -0800
X-CSE-ConnectionGUID: ZjIa1YvdQPKX9N2dJJwzWA==
X-CSE-MsgGUID: cQTBVLsXQ3qkbQ1hKFX1OQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20369962"
Received: from silpixa00401971.ir.intel.com ([10.20.226.106])
  by fmviesa012.fm.intel.com with ESMTP; 21 Dec 2026 04:12:33 -0800
From: Giovanni Cabiddu <giovanni.cabiddu@intel.com>
To: herbert@gondor.apana.org.au
Cc: linux-crypto@vger.kernel.org,
	qat-linux@intel.com,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Ahsan Atta <ahsan.atta@intel.com>
Subject: [PATCH] crypto: qat - initialize the sysfs lock
Date: Mon, 21 Dec 2026 12:12:22 +0000
Message-ID: <20261221121230.40512-1-giovanni.cabiddu@intel.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Research and Development Ireland Ltd - Co. Reg. #308263 - Collinstown Industrial Park, Leixlip, County Kildare - Ireland
Content-Transfer-Encoding: 8bit

accel_dev->sysfs.lock serializes the access to the ring pair number of
the rp2srv attribute, but it is never initialized: rp2srv_show() and
rp2srv_store() take an rw_semaphore that only holds the zeroes of the
devm_kzalloc() allocation of the device.

With lockdep, the first write to rp2srv reports it and turns lockdep off:

  INFO: trying to register non-static key.
  The code is fine but needs lockdep annotation, or maybe
  you didn't initialize this object before use?
  turning off the locking correctness validator.
  Call Trace:
   register_lock_class+0x574/0x590
   __lock_acquire+0x215/0xcd0
   lock_acquire.part.0+0xc8/0x240
   down_write+0x8b/0x1e0
   rp2srv_store+0x11f/0x1e0 [intel_qat]

Initialize the lock in adf_sysfs_init(), before the attributes that use
it are created.

Fixes: dbc8876dd873 ("crypto: qat - add rp2svc sysfs attribute")
Signed-off-by: Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Reviewed-by: Ahsan Atta <ahsan.atta@intel.com>
---
 drivers/crypto/intel/qat/qat_common/adf_sysfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_sysfs.c b/drivers/crypto/intel/qat/qat_common/adf_sysfs.c
index 8daa69a76b01..951ef017ef88 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_sysfs.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_sysfs.c
@@ -340,6 +340,8 @@ int adf_sysfs_init(struct adf_accel_dev *accel_dev)
 {
 	int ret;
 
+	init_rwsem(&accel_dev->sysfs.lock);
+
 	ret = devm_device_add_group(&GET_DEV(accel_dev), &qat_group);
 	if (ret) {
 		dev_err(&GET_DEV(accel_dev),
-- 
2.55.0

