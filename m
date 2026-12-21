Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870869;
	b=m5sf/Vowx7u1WiOUqeIkUtlC22ha867XCjaNQCeVTM7ogdgPA4kJMv2ABqubJRJTC0rt
	 FCYIXDE9ZXIpjYOY5vHtfqUBW64RkaOZAaB3r1x+fauJjuS1e+V/7mjBO7kqkXGkJyxWf
	 6S0nHKicDBGXTsqV9yHiglp/urBnkaOw5Tbxiti/JTsxU/P2XTGf5c81qyP583DjQMC4L
	 hz2VkV2PHpQXzS+nK3ZBpzUDg4DDEwuy1CWccilCIWq31mbnjG5WjzpO/Ew1qTJ6K5tdg
	 USJT6YWuT/vrhhd8MLz+ya6CW6HQzP9jk243+WePOtMB668z4b05PPgtuVA0o+pCRxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870869;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Organization:
	 Content-Transfer-Encoding;
	bh=OeDADYwZ7pG4etBL+UNgfHEJZJFEvudiYsOrXUmlvJk=;
	b=PUAlgWT146PE/fLdzl8MxzJWwBQ3Dng8b4/V1XUVnBVyYrmnbmcgpuYvuQVcMCI/cYce
	 gb31WEfP/PQOZ8MgUGUpvWJO81t8DfThSTxKbFadhccidWQzv+zqgKs6MqwC2WiiVyakj
	 JLICZdBypdttQVmKERq/s+9uYNu/SIBBkJjuCnbAApaeAhodRSyr53/hI1DI9Ym/5Saho
	 EwHUwxOscEISGC2xi5OqeCx45uxVZCs/w8AVqhU2ZDE4/PKIT6vA9nPs8te11LRSuscX2
	 8kPgwag2fGG5yx/BRQIT3b5o6Focq94IcuBplMbTkM2QChveptNwpiTcjz7YYfuMx4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+fIxlwX;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD59D606A31A;
	Mon, 21 Dec 2026 16:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD59D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+fIxlwX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797870869; x=1829406869;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=OeDADYwZ7pG4etBL+UNgfHEJZJFEvudiYsOrXUmlvJk=;
  b=j+fIxlwXXUUdTa7SjUuA+BAh0oJMPai5++DSmxnojTtbWm42kBDlj4bS
   xuFTnHUmsWTmeXza2Z6A/voHnW5mpmiiXJapTviGmyOfb+4hlIhroL4w6
   FeN3Fp26oUqU07PUvy8VnEmQCp8fFRvD0hl7XKrhsDoM4A4uXeCzfB1kS
   ClneAUuyHO1Bqp/VEcCysqDw+8kYHLO2cWc8KiflechJqEcT0Y//1kqq1
   UpCOI21r7K4TZDx1tq6z9pIPQKzstUWvQ6Cv0Fhlbb6Jx2tTnEyFs4F98
   NCUWi5RpI2uwnvj/bPtdH43tSRVsPY4RbmG8QZ5bV9zmMdC6gcpu7TQL2
   Q==;
X-CSE-ConnectionGUID: 1k/kKxBVSimsrTD56aIHqg==
X-CSE-MsgGUID: O0bKuKJnQkeSCVYqzfwqlg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6824105"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6824105"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:34:29 -0800
X-CSE-ConnectionGUID: bUof2JKNSf6uBzSE/CPcoQ==
X-CSE-MsgGUID: ruWtKQ/MTFiBBVOe1fsBfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18945048"
Received: from silpixa00401812.ir.intel.com ([10.20.226.90])
  by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 08:34:26 -0800
From: Ahsan Atta <ahsan.atta@intel.com>
To: herbert@gondor.apana.org.au
Cc: linux-crypto@vger.kernel.org,
	qat-linux@intel.com,
	Ahsan Atta <ahsan.atta@intel.com>,
	stable@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH] crypto: qat - preserve per-VF locks across a PF restart
Date: Mon, 21 Dec 2026 16:36:12 +0000
Message-ID: <20261221163612.86236-1-ahsan.atta@intel.com>
X-Mailer: git-send-email 2.50.1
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

Since commit 4469f9b23468 ("crypto: qat - re-enable sriov after pf
reset"), adf_disable_sriov() keeps accel_dev->pf.vf_info allocated when
ADF_STATUS_RESTARTING is set, so existing VF users stay valid across a
PF restart. It still destroys the per-VF pf2vf_lock and pfvf_mig_lock,
and adf_reenable_sriov() -> adf_enable_sriov() re-initialises them only
once the PF is back up.

That leaves a window spanning the PCI reset, from adf_dev_down() in
reset_prepare() until adf_reenable_sriov() in reset_done(), in which
vf_info is reachable but its locks are not usable:

 - mutex_destroy() on a locked mutex trips
   DEBUG_LOCKS_WARN_ON(mutex_is_locked()) under CONFIG_DEBUG_MUTEXES,
   and is a nop otherwise.
 - mutex_init() on a locked mutex is not debug-only. It clears ->owner
   and drops the waiter list, so the holder's unlock no longer matches,
   another thread can acquire the mutex concurrently, and any waiter is
   left sleeping.

Several callers can hit that window. adf_notify_fatal_error_worker()
takes pf2vf_lock via adf_pf2vf_notify_fatal_error() whenever vf_info is
non-NULL, and reset_done() calls adf_pf2vf_notify_restarted() even when
adf_reenable_sriov() returned early without re-initialising anything.
A VFIO live migration holds pfvf_mig_lock in adf_gen4_vfmig_save_misc();
commit 575185000539 ("crypto: qat - keep VFs enabled during reset")
stopped calling pci_disable_sriov() during a restart, so VFs stay bound
to vfio-pci and a migration can be in flight while the PF restarts.

Tie the lifetime of the per-VF state to vf_info rather than to the
SR-IOV start/stop cycle: initialise it right after vf_info is
allocated, and tear it down only when vf_info is freed. The ratelimit
state moves with the mutexes, as ratelimit_state_init() likewise
re-initialises a raw spinlock.

Fixes: 4469f9b23468 ("crypto: qat - re-enable sriov after pf reset")
Cc: stable@vger.kernel.org
Signed-off-by: Ahsan Atta <ahsan.atta@intel.com>
Reviewed-by: Giovanni Cabiddu <giovanni.cabiddu@intel.com>
---
 .../crypto/intel/qat/qat_common/adf_sriov.c   | 48 +++++++++++--------
 1 file changed, 29 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_sriov.c b/drivers/crypto/intel/qat/qat_common/adf_sriov.c
index f45ca2eecc00..2650226a5e3a 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_sriov.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_sriov.c
@@ -63,26 +63,45 @@ static void adf_flush_pf2vf_resp_wq(void)
 		flush_workqueue(pf2vf_resp_wq);
 }
 
-static int adf_enable_sriov(struct adf_accel_dev *accel_dev)
+static void adf_init_vf_info(struct adf_accel_dev *accel_dev, int totalvfs)
 {
-	struct pci_dev *pdev = accel_to_pci_dev(accel_dev);
-	int totalvfs = pci_sriov_get_totalvfs(pdev);
-	struct adf_hw_device_data *hw_data = accel_dev->hw_device;
 	struct adf_accel_vf_info *vf_info;
 	int i;
 
 	for (i = 0, vf_info = accel_dev->pf.vf_info; i < totalvfs;
 	     i++, vf_info++) {
-		/* This ptr will be populated when VFs will be created */
 		vf_info->accel_dev = accel_dev;
 		vf_info->vf_nr = i;
-
 		mutex_init(&vf_info->pf2vf_lock);
 		mutex_init(&vf_info->pfvf_mig_lock);
 		ratelimit_state_init(&vf_info->vf2pf_ratelimit,
 				     ADF_VF2PF_RATELIMIT_INTERVAL,
 				     ADF_VF2PF_RATELIMIT_BURST);
 	}
+}
+
+static void adf_free_vf_info(struct adf_accel_dev *accel_dev, int totalvfs)
+{
+	struct adf_accel_vf_info *vf;
+	int i;
+
+	if (!accel_dev->pf.vf_info)
+		return;
+
+	for (i = 0, vf = accel_dev->pf.vf_info; i < totalvfs; i++, vf++) {
+		mutex_destroy(&vf->pf2vf_lock);
+		mutex_destroy(&vf->pfvf_mig_lock);
+	}
+
+	kfree(accel_dev->pf.vf_info);
+	accel_dev->pf.vf_info = NULL;
+}
+
+static int adf_enable_sriov(struct adf_accel_dev *accel_dev)
+{
+	struct pci_dev *pdev = accel_to_pci_dev(accel_dev);
+	int totalvfs = pci_sriov_get_totalvfs(pdev);
+	struct adf_hw_device_data *hw_data = accel_dev->hw_device;
 
 	/* Set Valid bits in AE Thread to PCIe Function Mapping */
 	if (hw_data->configure_iov_threads)
@@ -195,6 +214,7 @@ static int adf_do_enable_sriov(struct adf_accel_dev *accel_dev)
 	ret = -ENOMEM;
 	if (!accel_dev->pf.vf_info)
 		goto err_del_cfg;
+	adf_init_vf_info(accel_dev, totalvfs);
 
 	ret = adf_dev_up(accel_dev, false);
 	if (ret) {
@@ -217,8 +237,7 @@ static int adf_do_enable_sriov(struct adf_accel_dev *accel_dev)
 
 err_free_vf_info:
 	adf_dev_down(accel_dev);
-	kfree(accel_dev->pf.vf_info);
-	accel_dev->pf.vf_info = NULL;
+	adf_free_vf_info(accel_dev, totalvfs);
 	return ret;
 err_del_cfg:
 	adf_cfg_del_all_except(accel_dev, ADF_GENERAL_SEC);
@@ -256,8 +275,6 @@ void adf_disable_sriov(struct adf_accel_dev *accel_dev)
 {
 	struct adf_hw_device_data *hw_data = accel_dev->hw_device;
 	int totalvfs = pci_sriov_get_totalvfs(accel_to_pci_dev(accel_dev));
-	struct adf_accel_vf_info *vf;
-	int i;
 
 	if (!accel_dev->pf.vf_info)
 		return;
@@ -281,15 +298,8 @@ void adf_disable_sriov(struct adf_accel_dev *accel_dev)
 	if (hw_data->configure_iov_threads)
 		hw_data->configure_iov_threads(accel_dev, false);
 
-	for (i = 0, vf = accel_dev->pf.vf_info; i < totalvfs; i++, vf++) {
-		mutex_destroy(&vf->pf2vf_lock);
-		mutex_destroy(&vf->pfvf_mig_lock);
-	}
-
-	if (!test_bit(ADF_STATUS_RESTARTING, &accel_dev->status)) {
-		kfree(accel_dev->pf.vf_info);
-		accel_dev->pf.vf_info = NULL;
-	}
+	if (!test_bit(ADF_STATUS_RESTARTING, &accel_dev->status))
+		adf_free_vf_info(accel_dev, totalvfs);
 }
 EXPORT_SYMBOL_GPL(adf_disable_sriov);
 
-- 
2.50.1

