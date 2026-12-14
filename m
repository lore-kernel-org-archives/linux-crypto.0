Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257849;
	b=euIlul0CdyNUt6XO2t6lbGfOuahx1Zz6BAsRMqBOydTz8GAvyQQeeDGGXHkY4u7QAcbm
	 /1ftpExqAPyFuVnRsVWGOZR0LatbhRpeWGXyoZJKCjps3jv2f3+negRSIz989OYsiVjYN
	 kAbzRNsq0KLZEJoD1+qAys42bRZ/PB45srgIaR6VOYJDcx2EoDeOIZBhlMOQJ/BJJB38z
	 F3JiywOUD364jPgdCOnPx7laFLU6+mDVNzEMZ6z+l4yPiKokFeKc5X62RJ2z/0fFNp5ut
	 /nIXkYbQoJea2DRTF773jLa2eBpMFE7StJTiZDT+wie5NhmCNMq2qKK/qRGu/vplTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Ironport-Invalid-End-Of-Message:X-IronPort-AV:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=WVPPUwmBCE0G33/SJX+FkaO2O3kxoIlOmpqaoS+j3Y4=;
	b=qw8cbtxlufRVCtE8BY5FOOlB+fVIYiCcsym4ZdzBEVfzPOiMJzFF0esaUqYCAvVnDgPx
	 7YyXop117Eb+i9cELNAbq21Ri+Fm01ERzXiebFnqjmoTBblGxhqySLssyB+AmP2Oy/5ck
	 DxncD0CSgPLm66h3/LcsCxJ5Cwj/oarISZNAAsfZQdCM+NgMr1u35jPIe0gQ+f7MoxTXc
	 n32u11JI5OskjFYf4C1VHKOQqiIA5DtciuRQ2TJ4N5Q3kEKXdIhBQFwXtRyDEr3ouR2B5
	 hpuXEGugtjaCar8CVA5dKlY3PI96gZSS8304bsaz0PXS6oz4yt698x5scSm4FJnRgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AX2kFwM0;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF07606A31D;
	Mon, 14 Dec 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AX2kFwM0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797257848; x=1828793848;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=WVPPUwmBCE0G33/SJX+FkaO2O3kxoIlOmpqaoS+j3Y4=;
  b=AX2kFwM0jigbh374ltIWe/DG7j4u53kxt2qiJErmnEZ+ktKXyM6rSWMs
   IDCWOGFyMIbsdvfIrZdhNXYJCG3fqbtkkA8hy9StgnXDJJfTC8YlIMLoD
   JcpGDagN4LFoT+9iupJUJnL6cp2QmxWu/mXc8IGRG6lrQEtSiuR0SHUSu
   plxs5TTqDLRExHly0c4Vge5D0zt2TtPhX8dqNbAprJbRVszSIOPG3F1Gw
   yUGI+tbR+PY9AcxQmXI1pbgkaGhVMFWMBIo/hXdVPI6iEOBgCCtxU2aOM
   GTKokwMFMiSvFY2EocLWhLkl5CKGaujkhHPwFut5Pgs4D5UdXFfkO6KEv
   w==;
X-CSE-ConnectionGUID: mwcJOu9vReyEwt0OYHH0aA==
X-CSE-MsgGUID: 8HOUTqM9RQGBqAJsbLHYPw==
X-Ironport-Invalid-End-Of-Message: True
X-IronPort-AV: E=Sophos;i="6.29,100,1794873600"; 
   d="scan'208";a="36949687"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:17:20 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:14242]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id 128a7c46-26f8-413c-a292-869091f53093; Mon, 14 Dec 2026 14:17:20 +0000 (UTC)
X-Farcaster-Flow-ID: 128a7c46-26f8-413c-a292-869091f53093
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 14:17:19 +0000
Received: from dev-dsk-connordw-1a-43da851f.eu-west-1.amazon.com
 (172.19.98.255) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 14 Dec 2026
 14:17:18 +0000
From: Connor Williamson <connordw@amazon.com>
To: Ashish Kalra <ashish.kalra@amd.com>, Tom Lendacky
	<thomas.lendacky@amd.com>
CC: <connordw@amazon.com>, <nh-open-source@amazon.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "Tycho Andersen (AMD)" <tycho@kernel.org>,
	"Pratik R. Sampat" <prsampat@amd.com>, <linux-crypto@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] crypto: ccp - Add the remaining SNP_PLATFORM_STATUS byte 03h bits
Date: Mon, 14 Dec 2026 14:16:57 +0000
Message-ID: <20261214141659.22177-1-connordw@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The SEV-SNP firmware reports three status bits in byte 03h of the
SNP_PLATFORM_STATUS output, next to IS_RMP_INIT:

 - ALIAS_CHECK_COMPLETE (bit 1): the firmware has completed memory alias
   detection since the last reset and found no aliased addresses. This
   is the mitigation for CVE-2024-21944.

 - IOMMU_W_SAFE (bit 2): the IOMMU write buffer vulnerability is
   resolved. This is the mitigation for CVE-2023-20585.

 - IS_TIO_INIT (bit 3): TIO_INIT has succeeded and SEV-TIO is
   initialized in the firmware. Cleared by SNP_SHUTDOWN_EX with IOMMU=1.
   Only reported when the firmware supports SEV-TIO.

All three are currently part of the reserved field in struct
sev_user_data_snp_status, so userspace has to decode the raw bits
itself, e.g. to check whether a host is mitigated.

The structure layout and size are unchanged.

See SEV Secure Nested Paging Firmware ABI Specification (#56860),
revision 1.60, section 8.5, Table 47.

Signed-off-by: Connor Williamson <connordw@amazon.com>
---
 include/uapi/linux/psp-sev.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/psp-sev.h b/include/uapi/linux/psp-sev.h
index 536626abe6db..5c552ba8927f 100644
--- a/include/uapi/linux/psp-sev.h
+++ b/include/uapi/linux/psp-sev.h
@@ -196,6 +196,10 @@ struct sev_user_data_get_id2 {
  * @api_minor: API minor version
  * @state: current platform state
  * @is_rmp_initialized: whether RMP is initialized or not
+ * @alias_check_complete: whether memory alias detection has completed since
+ *			  the last reset and found no aliased addresses
+ * @iommu_w_safe: whether the IOMMU write buffer vulnerability is resolved
+ * @is_tio_initialized: whether SEV-TIO is initialized or not
  * @rsvd: reserved
  * @build_id: firmware build id for the API version
  * @mask_chip_id: whether chip id is present in attestation reports or not
@@ -215,7 +219,10 @@ struct sev_user_data_snp_status {
 	__u8 api_minor;			/* Out */
 	__u8 state;			/* Out */
 	__u8 is_rmp_initialized:1;	/* Out */
-	__u8 rsvd:7;
+	__u8 alias_check_complete:1;	/* Out */
+	__u8 iommu_w_safe:1;		/* Out */
+	__u8 is_tio_initialized:1;	/* Out */
+	__u8 rsvd:4;
 	__u32 build_id;			/* Out */
 	__u32 mask_chip_id:1;		/* Out */
 	__u32 mask_chip_key:1;		/* Out */

base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.47.3

