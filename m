Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206081;
	b=O3B0CWZkVoc0G9gOWTSmuNUJx77gQHViQbA7rpWh9nmrqvWiaUIVCbccb7TSyg9OqL4b
	 pXlayFyrnhoRnPzY8x3tvAxASTxCtee8vsvecoYCk7Bv1mT3evzpyGCTGmjQBCe+l4Xco
	 /AQU5LkiC5MMVsFRZb+tvNPmXrESHxMdv+7sJ0Yksg7y4gP7CxBYSkAE43AsZA3LcBDGH
	 xyuwEmg5e6i0OIPizCFOD6skoYGcVAqiNMK41bnrXr06i7GYTpo4eHBzjwq0WuP8K2OAD
	 3mgt4wi2ULtXf0g0PcWcjTRTfDOtI6IdIGggujzTZ/URt3HMUa9EXFK8xyiaqDgb2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H6JuaHlgOFaTRvm4ik6+FqVcECQ77XVTUFxb5teXNtM=;
	b=hJQ6RuCo5N6pTWsA8HCMBPruTGwM6E4gymPfgQfGTW+BxPHsixic59KB8JkmIwHJyWNT
	 G9tDDWOYWN0HVHX7N0rQlpZ15EPJDr6HFlO/x2xPGiKsqYqJ9sI4PKZOhNwkpu7Do2Kzk
	 pdPiGM6W3ujObAuDcC0A8Ic6FNbqhX6oNfJGDTsua2LSvpXPK5LIEIaoD87i/gN2qUH7h
	 /f17QdLADENxnZRzdQ/SAIknu13xLJolpBbpz7LOdCf5n9w+H3rE7XCiBxRvngTE08Axr
	 0YsnlM3SbqH1b8XdtlO4WTv40vEAEtpb1Khf2I4g2p72/KDOhCw2IUcg4aF+bVjKHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0PDHRSP;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E524A60A262B
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E524A60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0PDHRSP
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so8635591f8f.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206079; x=1796810879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6JuaHlgOFaTRvm4ik6+FqVcECQ77XVTUFxb5teXNtM=;
        b=d0PDHRSPnABdQx8Xq3p6rQpKM5jMdlAsbZcPhCbU8cYoQNyRviMsZvCtxvNgyKj5Ra
         LWh4Mjog/IS+zcWvCGnyRWwjK7wBwDStbECNwf3Vr0lSqf8RD6pHz42jrVH9tI+bMTxg
         K5m1EVPWkoZvQSrgODeFplATakGVX6xpqtZWdzsSdDwMWlhONJIBOeKCSoCdCD1wyGME
         R5QjofiVnAIqRt+p56hqlBfQWSBcJZqIan8zchBmnoYO8lHAoN7RoT3kuL0kCQwFeqbz
         06RpO2ryZybkoo4GJ3nPgQkOYLKUOih2T7VE7TbPl7OTuUKdUWDB+Ayiz35WBe+0mztV
         yDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206079; x=1796810879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6JuaHlgOFaTRvm4ik6+FqVcECQ77XVTUFxb5teXNtM=;
        b=Jvc+rKJ4feBB3C57FuweG5VfFpxsiayyGAWpUNQh65HEi/dfksI9ER3yYaDKxxnI0g
         r7utRBAPepVp0cJUfR4uDn/c4d0Ozl3mwc65WM4GnKo/+3dGGgojvrZeOv7CN2/6xjsJ
         zUfyK0C9weWZ3xGq3eXBBAyqnM7ZZSBJwUu5GGBseNtXuLUcRBpbkLZBJ7cJJsJ+fchh
         Sl5/ImgwLSS8NEBWxwCNNqHZL5AslJ67RoPCeaS8eWRAjEYdrNaH3Esy/iEiH6onOIA7
         FzwTsFFD51B0iHmXLlIaJyfnDGZ0Qf2uSvo11uyrXDI3Fe/C5mPS3d5QYqyM4qInfYzt
         TOsw==
X-Gm-Message-State: APuU4Z9RL2TRq0aHMFzHsNJLmbcy7R9djA1SdE1yjbUQUQ2W1mSHWPra
	vQdI7EdWbHfiGRAADWRKaOwGofuQ+F6O6LTKf/8qI8w0Njygb3xF3+h2
X-Gm-Gg: AZFdTZfzk6OI1Krmi0m+W7al4KpBXyMjNDndiY0T15luh9indsE6sbWeJ4yxFRs/keB
	qhboav7gqG2AEqs8JdgdGMuM8NUDGUyTaEBLL/WLX/6ChwVOqgyz2utieYbjf7LbSAYTTS4Qet/
	Teni+atvLUR5ZTJT70dTgCfb8kBE9wDsfXbhcS8mqBW0NMb4JrSmKpe+3FKZ6FnEzhsaDhVE9Up
	jikwjB8ZFzgXQaN7jljfoTNWynuAThhFyoAcdnCod0C95VnRdwK2eQc/pUun+b1EWr1B+2rI1Wg
	z+tn/IOvvmJT451gwjkqSWasRIyQYQAKelBNpaOy7OJwdGSmNpOwaPcco7SSJtH9/JZT8BU0jTR
	VgHoM65pjkkXtJjAkS4ByMFyybWZ4MMaRGBqcFtqZxD16Y61Y1d+vGeA5BLPYt/L+nojUUuSPec
	1uq3CRxZg1Ms7yp+5a0wr/2aP49tIdSPol+RJ4XqW5Y69/eCOdsVbzQ/ChupS21I03V2AJt02rp
	mSl/5AhypH0GrvG09LP2zPf8Cz04VuKWPk97/dCrfeKZaURtdBdQcozYUf1/itzvGGkrbpmfkA/
	Sk2QMPoyeCOUn5//WpDsbrZerutp803KqpuEdFLkOCBtmg==
X-Received: by 2002:a05:6000:470c:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4abb759dd4dmr74368529f8f.48.1796206079277;
        Wed, 02 Dec 2026 02:07:59 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 19/35] crypto: amlogic: hasher: add one-shot digest path
Date: Wed,  2 Dec 2026 11:06:58 +0100
Message-ID: <20261202100714.115460-20-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

Implement the ahash ->digest callback so one-shot SHA requests are sent
as a single engine transfer instead of the init/update/final sequence,
and skip the spurious trailing block for digest requests.

Also unregister the hasher on device removal and lower the "hasher not
supported" message to dev_dbg.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  9 ++++---
 drivers/crypto/amlogic/amlogic-gxl-hasher.c | 29 +++++++++++++++++++--
 drivers/crypto/amlogic/amlogic-gxl.h        |  5 +++-
 3 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 3a6bac10bb04..38b9645386ae 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -237,6 +237,10 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (err)
 		goto error_flow;
 
+	err = meson_hasher_register(mc);
+	if (err)
+		goto error_hasher;
+
 	if (IS_ENABLED(CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG)) {
 		struct dentry *dbgfs_dir;
 
@@ -247,10 +251,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 #endif
 	}
 
-	err = meson_hasher_register(mc);
-	if (err)
-		goto error_hasher;
-
 	return 0;
 
 error_hasher:
@@ -269,6 +269,7 @@ static void meson_crypto_remove(struct platform_device *pdev)
 	debugfs_remove_recursive(mc->dbgfs_dir);
 #endif
 
+	meson_hasher_unregister(mc);
 	meson_cipher_unregister(mc);
 
 	meson_free_chanlist(mc, mc->flow_cnt - 1);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
index c83739ec3456..978cdcd8a4f9 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
@@ -51,6 +51,25 @@ static int meson_sha_final(struct ahash_request *req)
 	return crypto_transfer_hash_request_to_engine(engine, req);
 }
 
+static int meson_sha_digest(struct ahash_request *req)
+{
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct crypto_engine *engine;
+
+	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
+
+	rctx->flow = meson_get_engine_number(tctx->mc);
+	rctx->begin_req = true;
+	rctx->final_req = true;
+	rctx->digest_req = true;
+
+	engine = tctx->mc->chanlist[rctx->flow].engine;
+
+	return crypto_transfer_hash_request_to_engine(engine, req);
+}
+
 static int meson_hasher_req_map(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
@@ -251,7 +270,7 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	struct hasher_ctx ctx = {
 		.tloffset = 0,
 		.src_offset = 0,
-		.nbytes = rctx->final_req ? 0 : req->nbytes,
+		.nbytes = (rctx->final_req && !rctx->digest_req) ? 0 : req->nbytes,
 		.src_sg = req->src,
 		.areq = areq,
 	};
@@ -310,6 +329,9 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 		if (!ctx.todo && ctx.nbytes)
 			continue;
 
+		if (!ctx.todo && rctx->final_req && rctx->partial_size)
+			continue;
+
 		if (!ctx.todo && !rctx->final_req && !ctx.tloffset)
 			continue;
 
@@ -393,6 +415,7 @@ static struct meson_alg_template mc_algs[] = {
 		.init = meson_sha_init,
 		.update = meson_sha_update,
 		.final = meson_sha_final,
+		.digest = meson_sha_digest,
 		.export = meson_hasher_export,
 		.import = meson_hasher_import,
 	},
@@ -421,6 +444,7 @@ static struct meson_alg_template mc_algs[] = {
 		.init = meson_sha_init,
 		.update = meson_sha_update,
 		.final = meson_sha_final,
+		.digest = meson_sha_digest,
 		.export = meson_hasher_export,
 		.import = meson_hasher_import,
 	},
@@ -449,6 +473,7 @@ static struct meson_alg_template mc_algs[] = {
 		.init = meson_sha_init,
 		.update = meson_sha_update,
 		.final = meson_sha_final,
+		.digest = meson_sha_digest,
 		.export = meson_hasher_export,
 		.import = meson_hasher_import,
 	},
@@ -463,7 +488,7 @@ int meson_hasher_register(struct meson_dev *mc)
 	int i;
 
 	if (!mc->pdata->hasher_supported) {
-		pr_info("amlogic-gxl-hasher: hasher not supported at current platform");
+		dev_dbg(mc->dev, "hasher is not supported on this platform\n");
 		return 0;
 	}
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index a44290fcf3a0..3f1ce6c05558 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -161,7 +161,9 @@ struct meson_cipher_tfm_ctx {
  * @partial_size:	size of the partial buffer
  * @partial_addr:	physical address of partial buffer
  * @partial_mapped:	indicates is partial buffer currently mapped or not
- * @flags:		request flags (for example, is this final req or not)
+ * @begin_req:		indicates this is the first request
+ * @final_req:		indicates this is the final request
+ * @digest_req:		indicates a one-shot digest request
  * @flow:		the flow to use for this request
  */
 struct meson_hasher_req_ctx {
@@ -173,6 +175,7 @@ struct meson_hasher_req_ctx {
 
 	bool begin_req;
 	bool final_req;
+	bool digest_req;
 	int flow;
 };
 
-- 
2.47.3

