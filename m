Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206069;
	b=zwZP8xNYHpDErXo8W/sk6GoyBQWFSOM75gJgqO8FepSEAHK6onHZKJI7CQHT5JwcqQkg
	 xl2ckoAdReUIdKvje6xiDbS9CWLtPBz/ovKeCNZWfQFc+jqw/qFyftFuYkjUcnBe1mtKn
	 6pTO1+BGpOL0AWZT2Y0JQnpw9wQzjapHDwUYJR015O686CDooBezTsmIFUw/wtTgBJ/3f
	 v/CtUg5blB7JDtlvfttoq1fWs/OEEkSNi4aIwpSCUf8bnRUcugTNKO21pwoTP2ruadqLO
	 qHFy6F81NaWLILlQRBXlUej5M+OOCcAQJQh6is/mJMhOJC+vLzJJTsreUQmrOzr+Mlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
	b=LfpL/TExWT32NrTTyEX4AG/JFgP0kh/s75wbIYJL15U7wewtsl4pchzV9x7amqHqyuu+
	 UtUV30RLmP1B2vsPh7/Rslx5LyOzMASm66Hixn3hrMx2zbSd3mmx1z3cbrwjUL5AIiFvX
	 KsWEpl1mvLSszEEo+83kX1FPEPfWlvdabl2YRaVMknLw+c9FCgzhdlHpjhDLZyBXzsNQQ
	 ca9XtRICi2Vx8YzcnLOaPLwSj1KiVYF2FyMzskFv4ZFbrXA+0eG80sx6V6x+mxm/x3vyI
	 bkK83MNigur/1rZz04Q3yBs6x3d1zY02xZ3ykUdhNwTvYeNFm4YDqSWcgQhq4nQYRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqBjZ7Ug;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1493560A3815
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1493560A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqBjZ7Ug
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so89977165e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206067; x=1796810867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=GqBjZ7UghHYNqZQLHAkqiPn4eOnl1NzWAm5j+sE5pioh4tS1eTWzu1AwvWENR6lA/o
         /fGX1DK1He8kryLN9ZIKmjS6+y2gTWgnfxJF2oxlgn+7XhRQUaOBsyPolZh1MwymUKwq
         u/uACWKUoJqEbUH4zPXvlRfezH/jTrk19ia7IFua6PQfISIdN0FXC2x12T5z10G4gZnD
         36caQhZ0U3up7AmTh4K7CrxopXSBBkoiUTEbFAnLTfKRVyfuqq5Ks/soS+YVM/kZmCqM
         2LzyQJa/cC5QxB+2wUnCXkAfd88/3rnaskpeaTjprLhGJk/Cpxz9HPvSqAB4L59X7FAa
         4y1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206067; x=1796810867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=F6ydq0m7rUrsaXrRYqLTpubCSAPF028O0hbn9PO67Elkyd2nT5I/6Lz5RHx58k4Ahd
         CQJIcnQuAOmrn6RfBjwDK9Xz2Vpjp25JPbO3YsANTP8mtkrR1vXHdQ9l+eXoDZCUj1AZ
         ghgQZg7lE/QaHFHDv6NiPdBG+CitoSOntemBLdItthhV+1kfdnVzU73AQAy1IVAGxoKE
         Z+IBMyr7YoKr/f8FiOqg893utgQ66L7jyrPPhqO2zXQx//U+6RDSMl7y8FoMF0jsfjbv
         qFXVd5VSu1wv7OUKO3MFNTIssFLIo9hU2bBdJMIabZaMMjRKJ/npInvtKFY2AEotjWu+
         rmFQ==
X-Gm-Message-State: APuU4Z+kNo0LcLYmcsgHySlPyWdqHTKp4QAsVcgmiil3y++biSvSvMGH
	ra0j1ue6p4T+xZYbVZ5jDR7UnUIYJ645Avzk9+uF+tJJ0UkoohtrAs/G
X-Gm-Gg: AZFdTZd2tQfpNnIxSPvOjNOABNGCEZhxel5ZJPxlr4thk4cWwzUtDcB9Q261yE6EYj/
	fGe7byTUnJugxUb7HM4gXMcOAQWPMRESo9HhL24YfVY1cCrnFnzvMbouJuO90h65345knta9rWq
	LjlaM7YE84Cu2TFO+W+hEaD5tAy1ocFXMXs9HjrU+9gsc6sjEiKZjRMcdclSCZ0RdC7sEo8DKkB
	DaxadJDb0XqvHCxtsLm62JL2i8srN2imYUAZpxpfyPL4NrN0CZ8+XB1Y9p9kXfjU9ViaWdcQ34t
	t6SxGRhC61Oa1/10bLgbKjBkEcn/lYRAFFbwIuuBFYIEzfPAfs5+6tj/NE7erPwjGnNw2waDQ2h
	f8mFUvdUyHvh7VER+PZRQcIbgBRVqRH+8k0Usw4NdwnjZf1KAJuH5USBEZw3rVdXdGw8CSYjZDY
	5ZPu7GwIG77gYX9ZUGrMtKE9r0tR0oY0QC0+VvYMICS4p1aRennOgY158k1+MJT2VSO/8gbJeq5
	OKIa8qdPrGApWNEzutPozrN7iocV3GYSEnFwXbO3OIGTizHeSU+eZ1UOpuzwO7UHd0Pnzv0nBvE
	r+x8MU3U+ruuXYWKFFA9UBQ7cDIJP/nPt2HI5W82xmZO/A==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr809375645e9.34.1796206067471;
        Wed, 02 Dec 2026 02:07:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:46 -0800 (PST)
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
Subject: [PATCH v15 14/35] crypto: amlogic - Use fallback for 192-bit keys
Date: Wed,  2 Dec 2026 11:06:53 +0100
Message-ID: <20261202100714.115460-15-jnieto.alaber@gmail.com>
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

Unforunately, not all Amlogic SoC's have a 192-bit key
support for AES algo. In this case, use fallback.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 7 +++++++
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 1 +
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index df42940f1112..6070ee6b488e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -41,6 +41,13 @@ static bool meson_cipher_need_fallback_sg(struct skcipher_request *areq,
 
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
+	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
+	struct meson_dev *mc = op->mc;
+
+	if (op->keymode == DESC_MODE_AES_192 && !mc->pdata->support_192bit_key)
+		return true;
+
 	if (areq->cryptlen == 0)
 		return true;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 9676b86a5089..f530e238812e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -279,6 +279,7 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.status_reg = 0x4,
 	.setup_desc_cnt = 3,
 	.hasher_supported = false,
+	.support_192bit_key = true,
 };
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index b092d0c89cd8..a44290fcf3a0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -94,12 +94,14 @@ struct meson_flow {
  * @reg_status:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
+ * @support_192bit_key:	indicates whether platform support AES 192-bit key
  */
 struct meson_pdata {
 	u32 descs_reg;
 	u32 status_reg;
 	u32 setup_desc_cnt;
 	bool hasher_supported;
+	bool support_192bit_key;
 };
 
 /*
-- 
2.47.3

