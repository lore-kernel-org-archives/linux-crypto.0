Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022462;
	b=XMFngi3JsiReiDLIDQUBFX3KC3MJy4/IO2vPtLZHgtn0QL2dPrHGmZAwY2+yf5/gsqEX
	 jQavVYvWJ/GOLIzy19DjZCjlB5jj+jbzZErEUjqVKzmfVIWH5v3+3g068Hb/B0UwklpH/
	 jyGPVYk9E6LiAfQgpO1wQK4To29cssyEmV1pD4MfuEbvmPofiV+hrmJeE2kpIwO+0maUw
	 REpr2Y8KAL2rB70wVOGl6QhPq2Zub66EtKXGSKlgieLZS9yIgEApU6RVpP4GhoY17ZWmY
	 wzW1VCHXteOv2JjNgqVqDkEACR8lUGNKBnsTDUfMVMA82fOQlNdi3wvsNX++ETvx3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6khFW4MeSnffWnXbKo+agNMNpLEDZlmRpZCCe6JqCNw=;
	b=Z2H6ApQmZmhZQnI56TYoXq277Cbf3MqEFs6dnJqNSUZZiFS/zE4V609gTODXas7YHOeG
	 Dl7yqFKSoUN38HXSPrsx6N7BuMMoKNL0P5k/dJF39ceuFxFe8fD4GKqQAs5wK71KdHPmg
	 aUfKYW3j8NwqDKBVBvTJUhvE3YXqFgv1dar0nfanyS4BMlAnucUfGgrCGxaXZSMbjRjWY
	 5EXE566bfbOgOeUrRj3cUwgQt8QraqKUe3VZqSaw3XJ7Zwh9VO3lZhzklVqkjoEAh6NXq
	 aTmX7qiVbHeHNFJCCTwhyzhMYyZeYXo4OpbzIXrT4sFT0jlUq1AnnLLlO4c+Lio9QsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jztj7ZwB;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B995606A327;
	Mon, 30 Nov 2026 07:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B995606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jztj7ZwB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796022462; x=1827558462;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=6khFW4MeSnffWnXbKo+agNMNpLEDZlmRpZCCe6JqCNw=;
  b=jztj7ZwB3ZAgvIdUbKKuPpyuFztCdbanYUH55aOUflYuWtjFGjJ1q/YR
   434Qv1qPe7lCIaHutaUMSCKuia6hcTobIKGPYeb3TX9YYktqbI9ZbNNAT
   CjWThLaUDkTLaVRvvYAydPKY5pdaszQpR/jfqmzh8n1D36CFqfr+1lGsF
   eF6n9S/oLNd7+ySlJUo/xwADU/NedwJKhcNq6MrXTPPgYiTacT2yJAapS
   chiShpJA8e01u3zquHWrgt4KySWzXyD5/4D/UzdNr/vHyKiCFUeJh00PA
   FsFKyEy+Sdc4LhjIWveyXi88uIuiKRJA+0I29/qmTxKGyFUEidWy+lMFf
   w==;
X-CSE-ConnectionGUID: y7/wPPCBR5S8L+t5Qa+h7Q==
X-CSE-MsgGUID: 99DkPgvTT8SMRvGE/9tisg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4743303"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4743303"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:42 -0800
X-CSE-ConnectionGUID: emTQ1yHhT4SYfHpVba709Q==
X-CSE-MsgGUID: +wJXJ+t/Tp+AGXvyDHVd8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13465759"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:39 -0800
From: Fei Yu <fei.yu@intel.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Kristen Accardi <kristen.c.accardi@intel.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	"David S . Miller" <davem@davemloft.net>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: iaa - Only set cache control when the device supports it
Date: Mon, 30 Nov 2026 15:13:27 +0800
Message-ID: <20261130071327.3120126-1-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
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

iaa_crypto sets IDXD_OP_FLAG_CC in every compress, decompress and
verify descriptor. Cache control is optional: GENCAP bit 2 (Cache
Control Support (Memory), cache_control_mem) tells whether the device
accepts CC=1. The IAA on Nova Lake does not advertise it (GENCAP
0x671f00801f1411), and fails each descriptor with status 0x11 (invalid
flags) and invalid_flags 0x100, so no request is ever offloaded:

  total_comp_calls: 654612
  total_completion_einval_errors: 654612

zswap then stores every page uncompressed, which hides the failure
apart from the error counter and a "cmp-rec" dump per request.

Set IDXD_OP_FLAG_CC only when the device advertises Cache Control
Support (Memory). The capability is read once when the IAA device is
added, and stored in struct iaa_device. Devices that support it, such
as the Sapphire Rapids IAA (GENCAP 0x71f10901f0105), keep the current
behavior.

Fixes: 2ec6761df889 ("crypto: iaa - Add support for deflate-iaa compression algorithm")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Yu <fei.yu@intel.com>
---
Tested on Nova Lake (v7.3.4 based kernel, iaa_crypto and idxd built
out of tree with this patch): 7 rounds of 512 MB swapped out and in
through zswap with deflate-iaa, data checked with SHA-256 each round:
915727 HW compressions, 858471 HW decompressions, 0 einval or timeout
errors, 0 software decompressions. Without the patch, all 654612
compressions of the same test failed as shown above.

Tested on Sapphire Rapids (Ubuntu 6.17.0-42 kernel, iaa_crypto of
v6.17.13 with and without this patch, built out of tree): GENCAP
0x71f10901f0105 on all 8 IAAs, so CC stays set. An fprobe on
idxd_submit_desc() shows the same descriptor flags with and without
the patch (compress 0x1010c, decompress 0x10c, CC included). zswap with
deflate-iaa, 3 rounds of 512 MB each, data checked with SHA-256: no
einval or timeout errors, the same as without the patch.

 drivers/crypto/intel/iaa/iaa_crypto.h      |  3 +++
 drivers/crypto/intel/iaa/iaa_crypto_main.c | 16 +++++++++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/intel/iaa/iaa_crypto.h b/drivers/crypto/intel/iaa/iaa_crypto.h
index 56985e395263..172f28aeb279 100644
--- a/drivers/crypto/intel/iaa/iaa_crypto.h
+++ b/drivers/crypto/intel/iaa/iaa_crypto.h
@@ -68,6 +68,9 @@ struct iaa_device {
 	struct list_head		list;
 	struct idxd_device		*idxd;
 
+	/* IDXD_OP_FLAG_CC if the device supports cache control, else 0 */
+	u32				cache_control;
+
 	struct iaa_device_compression_mode	*compression_modes[IAA_COMP_MODES_MAX];
 
 	int				n_wq;
diff --git a/drivers/crypto/intel/iaa/iaa_crypto_main.c b/drivers/crypto/intel/iaa/iaa_crypto_main.c
index c9ab4b83ae02..3824b2240311 100644
--- a/drivers/crypto/intel/iaa/iaa_crypto_main.c
+++ b/drivers/crypto/intel/iaa/iaa_crypto_main.c
@@ -545,6 +545,14 @@ static struct iaa_device *add_iaa_device(struct idxd_device *idxd)
 		return NULL;
 
 	iaa_device->idxd = idxd;
+	/*
+	 * Cache control (CC=1) hints the device to allocate its writes in the
+	 * cache. It is optional: a device that does not advertise Cache Control
+	 * Support (Memory) in GENCAP fails each descriptor with CC=1 with an
+	 * invalid flags error.
+	 */
+	if (idxd->hw.gen_cap.cache_control_mem)
+		iaa_device->cache_control = IDXD_OP_FLAG_CC;
 
 	list_add_tail(&iaa_device->list, &iaa_devices);
 
@@ -1194,7 +1202,7 @@ static int iaa_compress(struct crypto_tfm *tfm,	struct acomp_req *req,
 	desc = idxd_desc->iax_hw;
 
 	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
-		IDXD_OP_FLAG_RD_SRC2_AECS | IDXD_OP_FLAG_CC;
+		IDXD_OP_FLAG_RD_SRC2_AECS | iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_COMPRESS;
 	desc->compr_flags = IAA_COMP_FLAGS;
 	desc->priv = 0;
@@ -1347,7 +1355,8 @@ static int iaa_compress_verify(struct crypto_tfm *tfm, struct acomp_req *req,
 
 	/* Verify (optional) - decompress and check crc, suppress dest write */
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->decompr_flags = IAA_DECOMP_FLAGS | IAA_DECOMP_SUPPRESS_OUTPUT;
 	desc->priv = 0;
@@ -1431,7 +1440,8 @@ static int iaa_decompress(struct crypto_tfm *tfm, struct acomp_req *req,
 	}
 	desc = idxd_desc->iax_hw;
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->max_dst_size = PAGE_SIZE;
 	desc->decompr_flags = IAA_DECOMP_FLAGS;

base-commit: 9fb9278d13dca54ce7ecd3254c7df8839e59f03d
-- 
2.53.0

