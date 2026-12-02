Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206266;
	b=Nj2hIu7Z4vjGBveN0QojMV4d+6Zsv2Dewf6lfmOsv0fZxDhgUsS3EpcUa0QG2r/nVNZf
	 KGs1VURZMpxPLaAKIHr9f8bQEN6vJ9oPBMoWBXAoRkVnHPJTf0eWijHv/tIy/wh86iisH
	 3BqNY0/dpLnTn+vZE0dOZwfUuW3H7v2Ds67zjrVP1IvSrRnAkGiJdw4cxTGnwTwtOYUG8
	 w8tN8ZDYd5lKx2AAyPtjPcUl7pVgTc8l7r482UE9JWMSx2X5hNsdQ51SGjbhBy0p1sHhK
	 6NC/luv7ZYMR3o7L2dFZpX7G3oVlt4Jzxf/IH+pprl0pmiazFrurSqHufDbTf1APupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
	b=ZBuIpyIKwA5qb/wR+4ggzewEV72+OfRpnYzxCuzoSAtKZk01Zg3IpKUdqffOLCcw4IOn
	 orvdYxmAJ2LvLToxv+80nMcAJJsa6WggvZyHQBJepkl7PQkZxe3AEhaKAOgqNned5wLLe
	 NQdrcPShFULIgXfuT5izO1syV1LDJLLQdohO8Ip3gECVQbefmX1T7EUe3KEhXPL3LmlFZ
	 gQfGFjP66zmPioFwqzAJh1iEmOVeUwAOEK7Cgc7YIFn262j+dnRgS7RMV0NlzNds/GxkT
	 XphsfzUwZJrFHevflvzsdWOfKokUKCdZYSWjy98a72b6L53ohG4vYx4BYZejwiERqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JScGFmH/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F63606A6A0
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F63606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JScGFmH/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119673315e9.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206265; x=1796811065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=JScGFmH/LxkdXcK3szNNSJiK5vDDHofO8wvKsGhyddJaHzGD5KRHyRyNrZrWkkUa2s
         bpyYY1TqwoN8AMtcL4nmJVyQexX5Zlw2wxr3k85m5nS9Hc7GDbUG5/yPpScPpUzln0nu
         ijqLIH4qGz+W4NMtHXJRtvQ8xwOhzlVPK2MA3pkQWTjIhJ/HF7HPV+MGlZY5qiNE1RKK
         35q+fSOI6GsZPoUqth9TfGco8j7cHJHdQta+vdQYpOINn1P4lo8CrHB4LfTxq3EH4lEg
         s6MoLdene3UdR958tdePqd0RGCrGPQh6IdJBxY8ndtsIksrwNPtbZMUQD0tj8D5FFlR4
         NByw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206265; x=1796811065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=URmphMLO6ADJaNHSfck8rj6d34LPUDEjvIikJ7dyTKG8njq9NSyPUHhcBe3zUkCAhv
         StiGnZQdgVPTF+IUQLFbOOms/PQz6CV6VgCErOnxYA/IB91G1wzgqeeZUK2Yrc1ICB1C
         hhwPioNJQbXvXEHS4iW8aB+i7lWVDgU8RpyYwydFucPnVVDsVQapsgQAnIpeEOFtj9jB
         uRFdT+BPrcwawVb3HVeO4eNe+tf0Bm33xac21s4ppB2+UQxJP82gFhFT4LK50VTmKu+2
         XkOmt5ZyOre7kHIYmNF022FO2IK5VacLOM+RVLrJfpru+FhZ4VBnPUi9gqDIsZU9Ja7d
         loww==
X-Gm-Message-State: APuU4Z9fsAJEfbNe/FwIkz12UIquvON+qxMPiHbV0HrTWGV2DBJ0Rgw1
	Wsk5uqLyx6xDvsYAtQQVMmzxuiPLzcE28gXJM1hTHFzZhbhlC6j2uxCp
X-Gm-Gg: AZFdTZcN6RYmO+v5cnYxYNqkRjcyok+tLzJI1Vipr84o80LE+bTPiO8SMLo/eSTnNyQ
	qjpaVgDR1+9Y0WHB9U9NJPNLfzcAFDSJWMCRZalnza0XNIFYT6M0rUYOhPTOiByHI5t/KTJjVHr
	rP4Ujo4ovc1DA44D9MADqFeVTHmJcEuRygTyPmgKGNapkjxRjreicPzYmy7ea7UxnGwe26BYUWi
	OpCdzmdmG0xNIZHYBddXqK3Sy4ptf9tn1PSVblsxXt8btkvi4hfaie+R6d4FOWg4gWozMn3pt7A
	LV3thenjAvEqNO9X22XAyESBduECf0qgJdURbryZp7yhVP0hrhQac74Ex2XVh/fmTvBh3347kBD
	bjejVDFCzNjon054Cp68c3nZvn1fVnEfWwDAOBIAu69l+oitO4BVRx3Wgdz8dKVEvlY5na4WBXw
	T6ETNlKUhtKymKcmwBmW0RvoSwxfs76pGVNLO5buERvg0A51wjcx9VNGnv5DgbczhRmcNOmVYjm
	11kldFR2tk6bcR8INzqmtKeFnM5EkhR4GiHDfUkw5Y97sdDAG+Gvv7xuxtunFtyd382PopJ/KQN
	q/RttDgFxqpMTn0RbjUqdpXzRcmmnXa3EQNk7hrLPnr8/A==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1006798065e9.5.1796206264797;
        Wed, 02 Dec 2026 02:11:04 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:03 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 32/35] crypto: amlogic: minor cipher cleanups
Date: Wed,  2 Dec 2026 11:10:33 +0100
Message-ID: <20261202101036.116145-12-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

  - Zero the unused tail of the per-tfm key/iv buffer in meson_aes_setkey()
    so re-keying a transform with a shorter key does not leave stale bytes.
  - Make meson_handle_cipher_request() static (it is only referenced from
    the algorithm templates) and drop its declaration from the header.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 3 ++-
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 53fd339ea7d7..e3a0b75c7daf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -378,7 +378,7 @@ static int meson_cipher(struct skcipher_request *areq)
 	return err;
 }
 
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
+static int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
 {
 	int err;
 	struct skcipher_request *breq = container_of(areq, struct skcipher_request, base);
@@ -482,6 +482,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	}
 
 	memcpy(op->keyiv, key, keylen);
+	memset(op->keyiv + keylen, 0, AES_MAX_KEY_SIZE - keylen);
 	op->keylen = keylen;
 
 	return crypto_skcipher_setkey(op->fallback_tfm, key, keylen);
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9c3df0d162b9..e76576f05271 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -219,7 +219,6 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 int meson_cipher_register(struct meson_dev *mc);
 void meson_cipher_unregister(struct meson_dev *mc);
 void meson_cipher_debugfs_show(struct seq_file *seq, void *v);
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq);
 
 int meson_hasher_register(struct meson_dev *mc);
 void meson_hasher_unregister(struct meson_dev *mc);
-- 
2.47.3

