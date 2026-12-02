Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206079;
	b=Zx9pno3szpkI9sId2rfWWooNNf4OSDrauDRUpSzi+DH07vBGgwM0ZuWYzDnikBmBrG80
	 Iva65evDP1gKdlAYC/q2D219KjnQqOxuKyVgSpAVPNaf5oL0JJM33DaDStSZR6IeEa6+a
	 do1zG2Ri5RjvhtseB8XsgSIYobfF9+GuOdLTp43CynLljBVW3Uza845hEoEAtufC04ha0
	 H3WXvDKx3o8J5fetTyvZ4nDVOVRLjc5QPRkDDfTvXietG3e7ArpYStuKujLkzT2Tfk8lI
	 WcyqNRkcmXmerXPzt6fmQ8DWSePbOf3iTpBNF7aiMtWXdJmmxFFsz8X9uVb2TdW+7yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
	b=UY1Jh/OV0J9qghJbJvtXreOWrTGmZfYCYeg2mFlOYDoYzDRRWD+f4uijfMROOwKOOGc/
	 YNzFrGGnv8tlpn5/zJC3rA/GJsRp43OaGJ1HFELvT9ybeu1i2zBBjD4iGqCHSdDBgZZHG
	 bczfxb7z6oVDALMYnsM5AMyxX6KOGmB+LIWKrmifeg/gKkY4DQOA0v8TUPq8oS8Krco5q
	 MPUyGoeOve1Dsbf1gShdK+BZwX9hvAJvLWIHA40PnVdmrLG+Cl8H/vOhH+ZyhXPALA7iq
	 aZM0t4LVY+rcgOnk06t1f9AAqpC018DAPfZcQ+5XxRQ990VaIVgTWC2qEt4p7zaDu2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDG2qJN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7B660A5BE1
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7B660A5BE1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeDG2qJN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12270588f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206077; x=1796810877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=GeDG2qJN8M+IjgvJbJzP9K4oJhjPu+pm4P+QmJjr5JqqI8hPtj/67aA+5jhABegiZk
         0gcZs2FGbscIf3EHLm+HM4rBEYYyWz2XRysVHuy3yK2rIYKJcR+BOs1bMt3jUNnSiptW
         iZw0X1VYW1ggjKBdIDwMtTShp9d6sZBcTIlyAi4sSsIb0yxgFSb5au6A9rK1NPIqV/o+
         l9SnfoAJkRDJzcUO+jy/cg96eJi6qEnv0NsMUAlPStROeo2Rx9Ygay0dNRjDgzxX76c1
         Ltjtm73Lg0wjBjpOebdRBQvZawdFSvVc41fc/Rx1HS6JAGjyek76XWZ2/L7830xnUpS7
         Awqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206077; x=1796810877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=acIiFzKry/6GQKJc3hmKV2K4DWAG2C9KSsvjovDcQ/hzA3X0VcvPj+p/R3AZ0NfxF3
         VJuWJ9jBgv1UseF8w26wA8telEQ1q7ToKlXwahQ+CEbD3EN5JaowV3WzJMWIl34asvmj
         vbdigkLa1dNEVYYp8NCoVzp30i/lyzhWl2593ICiLyqCQqM+uK+OJMsHq3LVqKqsaxoK
         99ut1UEAORuuCWMV7ad0eRdd+uLqg0mwtTZjesXInsLHeWMW+TZ7pGckH8dejwy1aqLz
         WH/5ERcibXM1F/qYoi3UUxXxOk762RL1CeU4B+fnKHDVrOxTECMzxORHXD3I79SpZANC
         rPiA==
X-Gm-Message-State: APuU4Z9qic638CEmxESwHeGOtcThblp52iU0OiIhXgTBb6odx1qmv9Al
	MbrSW4MZClazY9s1LnZeSzOV98kW2qXTTe/zT0aUPCfPCU6kmhq2ZSPE
X-Gm-Gg: AZFdTZeMqfaRLG29b4tO2fMI2aU61kumbo2X61MnUxXrX+NupOY7scg/PTVDFwIxYJ4
	FUdRcxxrQ+wFvUqFS2/hpvZqeONygNfsK3GfLNiE93kcnuXJhqczXHQr25nqJX6pwvr9VaRhwkw
	mKqInP1Pd/uVzqleddEDCkX1GnvdANmBqPGayqmKqh/vNktt6YAKWpXH1KKzyoVOvQ7eK8wQ993
	p4iRfEN0KHr70iiS3ejqYJHfU/LXMMYZtbaR0BBTqA+2flmYeE3Objx8Uxk0DxNw+MoSKXfwOqp
	54KECi8roTj0EE3zKAjm8cyJuXpzJewQnGG6a57Fgc6fXL9A51L+g/CavmYuBK7FiFL3PjaDy3d
	6L7zuG8Krgvc/mWu/4Ar6ZmUZPofYn2ZiUxZ1yZ0gaClbIVdptJjrDw9sX1u6nc/UsG02exjZap
	J3gs4JU6os3ZOfJcEH91FCvJ2lPIvvhzntkJUU7xbGleCUA6J1aL8Yw/ltZ63LE1HqV6NTnbwSw
	a4VDbNY2sxif9Ra6vE0BOeE0Yy+RtxBqZZSY6n6vMAe8Ec5XCM6gfPVwZJsoxlEbSqxadYiBCq2
	zJ+lTAV18vxuo0dnDqyEkl/6MjYddISBA7clmBBROeCNMQ==
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4b3e5d72317mr63392472f8f.24.1796206076867;
        Wed, 02 Dec 2026 02:07:56 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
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
Subject: [PATCH v15 18/35] crypto: amlogic: g12: drop CRYPTO_ALG_ALLOCATES_MEMORY
Date: Wed,  2 Dec 2026 11:06:57 +0100
Message-ID: <20261202100714.115460-19-jnieto.alaber@gmail.com>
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

The driver queues requests to a crypto_engine kthread and does not
allocate memory per request, so CRYPTO_ALG_ALLOCATES_MEMORY is stale.

dm-crypt allocates its skcipher with a mask that excludes
implementations carrying CRYPTO_ALG_ALLOCATES_MEMORY, which prevented
the hardware cipher from being selected.  Dropping the flag lets
dm-crypt bind to the engine.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 6070ee6b488e..72892fdcd55d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -498,7 +498,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
@@ -526,7 +526,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
-- 
2.47.3

