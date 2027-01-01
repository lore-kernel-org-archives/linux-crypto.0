Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812460;
	b=oVi1yjvi+UV1sSYWoO0sqKCXOCaIba5cBiY+X14uk6Tr/Nzp5kox1XGML7IX18Ho1oEM
	 8x3KNyRjBjq7LQfzJI7D93gvJ9qm6D6+tk5gO1mw3HNjDJvZLzSWrmNtp7Z1oSE5neFV5
	 zHmoOhuIWWAA4cJCFkMUGfwB2n2BeI65x0+ZUAOnLR4OrQBlc619VFRUt8eVIYxVjtz2d
	 H5tNby2kTrBZzMr0L5Xu7KMWgK4mMRkKnpW7zGa0dFuMrF7YDYpac3yuAVEEkvGeHagrJ
	 qDt53+3uT4h9pkTr3Klh59SqZXyM4nz16lse6GLs5yzTB43Eu59OH5fKEikQkWIWvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812460;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ocdxNDiGhNcJG+WcdYqgogG4bsFogsIuiANKL4gB/ak=;
	b=qZvgjs8P3QhL5nP/oV3vIxANoAa91GUFBdbLXjdxOvkB4E+18/rzquXlo7T1RqQMQ3du
	 9gNmy7qizKJ7gMaVq5qyc2mTM0YRBidcKGXeGfwJnu8+J9jPGiwJMLphhN6pjaGYyZ96l
	 b4V2D+J65qY/Fp+QSzM3diWNOw8beAl5XQ05Kj6qx8bUjwbCMsDbFKJng9jKr9TZDlCpP
	 v2alLh4lOOCODLqFEKVIL1AGMRsdKL9z6rFq08FyWMImmzWzc+ufuu0PSy1ISI2cYFaLH
	 1FnHAVXdcUAw1SJyAEobXLYKZ+JP33vnrJe0AYisLIn7nihGW8wkGy8FOu2wPoj6AJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="PISlUGv/";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC197606A31F;
	Fri,  1 Jan 2027 14:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC197606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PISlUGv/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oc
	dxNDiGhNcJG+WcdYqgogG4bsFogsIuiANKL4gB/ak=; b=PISlUGv/9o97rGB49h
	vICKjlpZZi1IslO2g1FE5qNpqEoP5xg169lewWjZ7N/tLFlrp3BdgypcdqTWviBB
	IWpOm8Z+JOs+ELwTVa8ieEiqpriKvEJeDwFKzFuBEuCKjJ5mtsT+rRKuK7UJp/x9
	cNDPuU3FDGjs1yww5pEtQRrYM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnr2cKszdr4Q76TA--.15092S2;
	Fri, 01 Jan 2027 22:07:06 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	sahil.malhotra@nxp.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net
Cc: meenakshi.aggarwal@nxp.com,
	gaurav.jain@nxp.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: caam - check and unmap protected_key DMA mapping
Date: Fri,  1 Jan 2027 22:07:05 +0800
Message-ID: <20270101140705.3171874-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnr2cKszdr4Q76TA--.15092S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw4xZw1kXF4xur4xArW5KFg_yoWrWr1Up3
	WDGFWUKrWYqF1aya4xGw1rtryY934rC3yIgw4xGF1kCa1DWr1rGry7CF4F93WDAr9YgF17
	AFWDuFy3uw1DXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jptC7UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wuXK2s3swuBsgAA3X

paes_skcipher_setkey() maps ctx->protected_key with dma_map_single()
without checking dma_mapping_error(). On mapping failure,
DMA_MAPPING_ERROR is stored in ctx->cdata.protected_key_dma and passed
into CAAM hardware descriptors.

In addition, protected_key_dma is never unmapped when setkey() is called
again on the same transform or when the transform is freed in
caam_exit_common(), leaking DMA mappings (and overlapping maps on repeat
setkey() calls).

Record the mapped length in ctx->protected_key_dma_len, unmap any prior
mapping before remapping and in caam_exit_common(), and check
dma_mapping_error() returning -ENOMEM on failure while clearing
ctx->is_blob and the stored DMA address and setting CRYPTO_TFM_NEED_KEY
so a subsequent encrypt/decrypt without re-keying cannot submit
uninitialized shared descriptors.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 66b9a095f7f9 ("crypto: caam - Add support of paes algorithm")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/crypto/caam/caamalg.c | 36 ++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/caam/caamalg.c b/drivers/crypto/caam/caamalg.c
index ddbd60cf3b3c..9c5fce197c55 100644
--- a/drivers/crypto/caam/caamalg.c
+++ b/drivers/crypto/caam/caamalg.c
@@ -124,6 +124,7 @@ struct caam_ctx {
 	dma_addr_t key_dma;
 	u8 protected_key[CAAM_MAX_KEY_SIZE];
 	dma_addr_t protected_key_dma;
+	unsigned int protected_key_dma_len;
 	enum dma_data_direction dir;
 	struct device *jrdev;
 	struct alginfo adata;
@@ -790,6 +791,8 @@ static int paes_skcipher_setkey(struct crypto_skcipher *skcipher,
 	struct caam_pkey_info *pkey_info = (struct caam_pkey_info *)key;
 	struct caam_ctx *ctx = crypto_skcipher_ctx_dma(skcipher);
 	struct device *jrdev = ctx->jrdev;
+	unsigned int pkey_len;
+	dma_addr_t dma_addr;
 	int err;
 
 	ctx->cdata.key_inline = false;
@@ -823,17 +826,29 @@ static int paes_skcipher_setkey(struct crypto_skcipher *skcipher,
 	dma_sync_single_for_device(jrdev, ctx->key_dma, keylen, DMA_TO_DEVICE);
 	ctx->cdata.key_dma = ctx->key_dma;
 
+	pkey_len = ctx->cdata.plain_keylen;
 	if (pkey_info->key_enc_algo == CAAM_ENC_ALGO_CCM)
-		ctx->protected_key_dma = dma_map_single(jrdev, ctx->protected_key,
-							ctx->cdata.plain_keylen +
-							CAAM_CCM_OVERHEAD,
-							DMA_FROM_DEVICE);
-	else
-		ctx->protected_key_dma = dma_map_single(jrdev, ctx->protected_key,
-							ctx->cdata.plain_keylen,
-							DMA_FROM_DEVICE);
+		pkey_len += CAAM_CCM_OVERHEAD;
+
+	if (ctx->protected_key_dma_len) {
+		dma_unmap_single(jrdev, ctx->protected_key_dma,
+				 ctx->protected_key_dma_len, DMA_FROM_DEVICE);
+		ctx->protected_key_dma_len = 0;
+	}
+
+	dma_addr = dma_map_single(jrdev, ctx->protected_key, pkey_len,
+				  DMA_FROM_DEVICE);
+	if (dma_mapping_error(jrdev, dma_addr)) {
+		ctx->protected_key_dma = 0;
+		ctx->cdata.protected_key_dma = 0;
+		ctx->is_blob = false;
+		crypto_skcipher_set_flags(skcipher, CRYPTO_TFM_NEED_KEY);
+		return -ENOMEM;
+	}
 
-	ctx->cdata.protected_key_dma = ctx->protected_key_dma;
+	ctx->protected_key_dma = dma_addr;
+	ctx->protected_key_dma_len = pkey_len;
+	ctx->cdata.protected_key_dma = dma_addr;
 	ctx->is_blob = true;
 
 	return 0;
@@ -3772,6 +3787,9 @@ static int caam_aead_init(struct crypto_aead *tfm)
 
 static void caam_exit_common(struct caam_ctx *ctx)
 {
+	if (ctx->protected_key_dma_len)
+		dma_unmap_single(ctx->jrdev, ctx->protected_key_dma,
+				 ctx->protected_key_dma_len, DMA_FROM_DEVICE);
 	dma_unmap_single_attrs(ctx->jrdev, ctx->sh_desc_enc_dma,
 			       offsetof(struct caam_ctx, sh_desc_enc_dma) -
 			       offsetof(struct caam_ctx, sh_desc_enc),

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

