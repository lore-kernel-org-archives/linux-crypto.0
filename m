Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206063;
	b=WfBltNpRjZZscrStNF42ka1MGy4IW9qI0chZrzRPLBXKEW1LkgUnKOu1epKq6th8hmBW
	 yOdDEWQul9HpiLHGG3YzAcxsp3PLYhRdNpr/+k4z8jEFiUYqRXlW56JjUD0Jztnw/8Hky
	 Vxf8vMAZC6xKkn0ltKrbEVdiv/dwP/qjrr6NlyqCcF3//41pevy5dP+WZsT1clinrOaRu
	 L8EFFy4fDxTzhPCsjsbv9JCpgU8HAqhS8b0YkQ3xkI4cQEx9iMtodKM9e087Tw0DGsqP+
	 kZVCEscmVVBWZzcmYQzhNa+Du+wAfgirMv2YykJ/dkA3Z5aRiGOq0gUOMhT1ZG4W8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
	b=UgSRLpXODJaJ2uBojauuaJ0RPwYF6zdYJi8AUAEtJ2hNnQ/CgIvrpAwniEyCMmTfZXeo
	 i7baHkExShwrECJEC4T+15zhTxHyvYG0zr7Rpm9d09fkXc/NJPtM5mvn2Ut7dXW3qeupM
	 fA6gbtYkNPY4BQDPqJpWIiO22xTqOAiMnO8PAUCSd77dF/ahQz2TF1qyvHR2snvXx5BWW
	 91R0roDvPN7PnsPpMU0sBaan67K2FtxG4Ys4wkUDEiJ8z1RpkXUjTH5Y/RM9fHBfuAm13
	 5tKeY1r1XGTs93yFEFOr7v2p5WNbcYVsXixTp6H8zoVc/KGq4kpBgvkgUsx+55zuezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSpKwmpQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4CA60A2637
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4CA60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSpKwmpQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122570725e9.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206061; x=1796810861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=pSpKwmpQ/nyyZtwAPsdKTElRcUPxL0eHhW7a/LoKWO0uGSwQgWW1fd6/m3cwzYDCTU
         Ni+8+4qZ5WpRJC6WJFwauPMNyAPilYl2vWFOkeiv0Eeis9owR9K+HeiGOy8JPSUH+ZDE
         Kw9DgG9rM9Jz22yLyxBNnyERkgLCLlnbsI3yEF5D2uoJXfIK54vnq2MGmAQzsapu4LS5
         Wtkn9a+NjpyymsyJs91YKBw/1CuXPTrGBFEkDCIePtoRb5ikiWRiL3OJeViV9F1GaJ9N
         nP7IWswcBqq/ic3/rRwXGwCgxWkWrJYOtlbxVRq0F9YRw3JvOReLtrLv9mQZrwBm6d64
         46yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206061; x=1796810861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=yckWpZNc9JKrHc4Uj0QiAWqFD0G3QxVr/tWxT9li3RnCZG9WKAm2SkSgqjzVA8DFJJ
         MiI0rAtXiv+lv4PZzFOEwZceHwRkID6Ew+9xa0oscBjAAQm/zGFba10UN+Gh4f2cGRAR
         uewiFGbWQX0qQ4ytqSnljg5jbOOHnDThWTezYYCZ/rZzXil8UfxTiM+wQt2wSidF2m+q
         ACWM393D6TBdL/jAIVGVawv1j1hwikkBxWj75+V6V1Tmi/Ae8thShu7QW2qFxdjnDy9m
         LFAWIuwGCY2nnM84GWogGHfgRtQmBQ6cOSi2qcIkc1lai8XOu8wq6TDUk0+MqYyZ1ITE
         vdJA==
X-Gm-Message-State: APuU4Z89HLCFQqmabgDXlXxx4ZqU/S4Tp3GvL8+kjbwK6c390s91us3Z
	lhL6ZaYznMZq6ILmiINiMbDNQqZ5/sJXVJfVF/nm6WKOfw/jBK0NERL4
X-Gm-Gg: AZFdTZcMRV7T3jel6XWwRQXyJzxPS8WMunjlwUqSLdI8prHDnEWzn2J3DOiY9pNBqMS
	AzMKXjd/yCXSaWaMhnFSm3Hk7dJ/aM5ubwNEF1MJzMLV0x39zBpJ5RxDZpytOUZkQRszXz2T/hH
	UC1THAdaxGdxRk9knYYOE/MtBnoo0mjo8ttjVtbCBENgiDAMX3xLaoeyP9QC6x7RBvyMf/qbxj5
	jBfIOvONhtvRgnOpZHE2CGO4Now5ePyscWz4rv+hkQ/gjWLLmMXdueTeKTLXuPLTGzyaY64No7d
	IUrLzw+l754XoTZk7wqxBeUf0Ph4j5vnTgNyAEBUjEp5JX1G/q0LfaOy2pT++Qp9+9bP62nNYSt
	6bNY6ccogrv3eFeHcQDMljNk2z3P0mXgg7uhgCOZpi9dPfceOw5hH0ovK+ivsez9Wa+la1cryMo
	YCTywA39d/ciyHMXwSwOLARrkwU30IBucjSrlpZ6cqLH2sG0A6yYRdjA9BZqvq2ZUjrndGMlv3d
	EvkW7M2xRKwY4mAC10oH6GOBJs2TEedDBHQgNZBZms8j8O9/FXBAv8irDZNkxLt7FPRtjsKRxsz
	LTV5sMaUlVpWXidjbjsUgOqDwqKydUVbanF54Hment8Wzg==
X-Received: by 2002:a05:600c:4f15:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bb88923954mr933681195e9.21.1796206060766;
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 10/35] crypto: amlogic - Cleanup defines
Date: Wed,  2 Dec 2026 11:06:49 +0100
Message-ID: <20261202100714.115460-11-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

It is bad to use hardcoded values directly in the code.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 24 ++++++++++-----------
 drivers/crypto/amlogic/amlogic-gxl.h        | 16 ++++++++------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 00d3247ebea1..c17ce5cc70a8 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -141,8 +141,8 @@ static int meson_cipher(struct skcipher_request *areq)
 						 ivsize, 0);
 		}
 	}
-	if (keyivlen == 24)
-		keyivlen = 32;
+	if (keyivlen == AES_KEYSIZE_192)
+		keyivlen = AES_MAX_KEY_SIZE;
 
 	phykeyiv = dma_map_single(mc->dev, bkeyiv, keyivlen,
 				  DMA_TO_DEVICE);
@@ -161,7 +161,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		todo = min(keyivlen - eat, 16u);
 		desc->t_src = cpu_to_le32(phykeyiv + i * 16);
 		desc->t_dst = cpu_to_le32(i * 16);
-		v = (MODE_KEY << 20) | DESC_OWN | 16;
+		v = DESC_MODE_KEY | DESC_OWN | 16;
 		desc->t_status = cpu_to_le32(v);
 
 		eat += todo;
@@ -214,7 +214,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		desc->t_src = cpu_to_le32(sg_dma_address(src_sg));
 		desc->t_dst = cpu_to_le32(sg_dma_address(dst_sg));
 		todo = min(len, sg_dma_len(src_sg));
-		v = (op->keymode << 20) | DESC_OWN | todo | (algt->blockmode << 26);
+		v = op->keymode | DESC_OWN | todo | algt->blockmode;
 		if (rctx->op_dir)
 			v |= DESC_ENCRYPTION;
 		len -= todo;
@@ -363,14 +363,14 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	struct meson_dev *mc = op->mc;
 
 	switch (keylen) {
-	case 128 / 8:
-		op->keymode = MODE_AES_128;
+	case AES_KEYSIZE_128:
+		op->keymode = DESC_MODE_AES_128;
 		break;
-	case 192 / 8:
-		op->keymode = MODE_AES_192;
+	case AES_KEYSIZE_192:
+		op->keymode = DESC_MODE_AES_192;
 		break;
-	case 256 / 8:
-		op->keymode = MODE_AES_256;
+	case AES_KEYSIZE_256:
+		op->keymode = DESC_MODE_AES_256;
 		break;
 	default:
 		dev_dbg(mc->dev, "ERROR: Invalid keylen %u\n", keylen);
@@ -388,7 +388,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 static struct meson_alg_template algs[] = {
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_CBC,
+	.blockmode = DESC_OPMODE_CBC,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "cbc(aes)",
@@ -417,7 +417,7 @@ static struct meson_alg_template algs[] = {
 },
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_ECB,
+	.blockmode = DESC_OPMODE_ECB,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "ecb(aes)",
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 608ce75f027a..15b4335942d5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -11,19 +11,21 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
-#define MODE_KEY 1
-#define MODE_AES_128 0x8
-#define MODE_AES_192 0x9
-#define MODE_AES_256 0xa
-
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
-#define MESON_OPMODE_ECB 0
-#define MESON_OPMODE_CBC 1
+#define DESC_MODE_KEY (0x1 << 20)
+#define DESC_MODE_AES_128 (0x8 << 20)
+#define DESC_MODE_AES_192 (0x9 << 20)
+#define DESC_MODE_AES_256 (0xa << 20)
 
 #define MAXDESC 64
 
+#define DESC_OPMODE_ECB (0 << 26)
+#define DESC_OPMODE_CBC (1 << 26)
+
+#define DESC_MAXLEN GENMASK(16, 0)
+
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)
-- 
2.47.3

