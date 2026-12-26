Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244853;
	b=SgUMo+JjTq70BTuC7ody1Pk5EKUKmPVCLj+OEf12oBaiJ+U/BofGuR+w1VamZC9ZtSPM
	 9IYLRtecj4UtKNNLqB0B/XvduM2RMx2AMlMSWEb+S1H366KnFxjTRA8et8cXeTRhWgqbu
	 y0pZwhylGsZrHXtPtoupoWRpWqokjAc+qyZd5fC6/9wI7WZPr9pcVi06kkRz2h8L6VqyM
	 sGIjt147OE5umgxOaQElSG6cJBBcyDWc53jO8iLfJUQqt5esGkFo5uqvBBLyCtme9Mi+H
	 wS9sfYzrObVoZNT0wVzbVrd6Ti1JAYgKPc1L9cAJW4HPk9Iag3qFt0xknCV3aup8k8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Iqc363RyIuZEE3fXJ4tIFk4B9ptZc/5NIu1vYLP4Ms=;
	b=ByV6DZI1Xci5F/fkahuL4hUgaqJD8aZjWyqqz/bAZjJ0x1yzyu4jgQrsfha3rHfMJZEF
	 K+J9EKIFjrreLR31raoJxoIz87P+gSJcpvaM6q5h9HpQ0NuK8MAsKSlCTxbztMORDo8d5
	 QmSjGj0PD36m+6wDrOdy2krxBCCxfnzx+8a3sQX8chrj1NQWeQN8v/OfZfFH2j5Vsjd5W
	 /1qX/XTG9xr1hae0y9tfU4baH4ACV52BNAzxL9ayIIPmer7SEvpmRX/ORiGTia5fo/bIk
	 HjfMATzeYC3GqMwZGKAiVq9cLqYcVQ9QW/Wr5n322lBrTW3ZIHibmAentv/u+Sp5fSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjmv7z1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0DD606A322
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjmv7z1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2464251eec.0
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244852; x=1798849652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Iqc363RyIuZEE3fXJ4tIFk4B9ptZc/5NIu1vYLP4Ms=;
        b=hFjmv7z1m8Slg7C13di+VklB0Ve1RcTxvJq0Eo7QBgzVSiIKYU1lfpOAD6HXVsrw7q
         MjLQVf4mpbsd52mjB6CBve70jkH7jNZ2yWfwi5R8A7rVAdcLscWFbUTA0/ug/L6iSbaG
         B652lq3xXkWPilFneRi1zH2KeG7faNFhvAOglKqjt/H4wxY0IyiZIk6hghXh5dBoNiXu
         /IizHuEEsLhYIe4N4yD/clqUkld0T8+OwVUa+LfHpPEhGKdnFr5aE8GcQ37dao037kB9
         0v2iTxJ1MBvRZkb0XJ1Bfr/+Vy2ClZBnlraQL9PuS4I2hewnH9I0t72PKAy1p6Qosdvh
         IZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244852; x=1798849652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Iqc363RyIuZEE3fXJ4tIFk4B9ptZc/5NIu1vYLP4Ms=;
        b=cCTEvdxYmWT31eVkSJ+M/WB8+3sFAD/y2R6EoQKZ8WyhhsU9/R4qOjS/K191yIit1e
         5kmb/aO1nPVb7Cs2Jmdh2UejxYmtNxnc/RJ8xzbXNABWnRUOKB/jno7RuBlIJ8xiESnL
         BJEILuxLu03o6RN9oidv3/hPQ73px4+7zIT5gXslS3gR28qtDZLkybBPCr5lOlmcv19t
         NCtroO0wD0ekEseZlC6lO6qOuDzrSkckCXlo+UEg4vmlpnlPaibMc6pzdK3ub+2dFUwu
         qGzdFUkkfRe99IZ5XcC9IjolR1DJCM5LBoWwz3vpFHJQeLoYJWmW7e/ff9N8Mf1coY5y
         UVew==
X-Gm-Message-State: AB4q+uG9oC/j0WnoAVBNTyL5X7M2lskyYLca2WR3AFVZzmMOQ+ZFkguM
	9cZVKsW8RtNKfCbyBgYVRfJRFc/ueMUtGLpi00TgxySb/Hq+LiJVsk8C
X-Gm-Gg: AZFdTZdZhYR4wR4JFP49TlNPtVdUhzzojRCdtp+SvIdYQUJkJjbIf2J52aodZmqqi6J
	uP5wCLHJ/ZGv3/m9BilSJMaXlPs+53Zg9RKTdPGZrY3k++dwPjwzUCIxortoj6V3CWeudKDjtcV
	cFLpb9kXH4ilRcsrU8kWQFQjRinI3BWTMhQJkYBfikC2ZuuELF+uav3FOUF6eoc3E113BcclSPq
	qvRB/SfdD6fV5/GZznIoZwEUryJgc9ScxMp9eLOVgvOxCebB+JnuGNU89rcUwGVKPfajkfutSc2
	caSV+7r8j1/ri3vpIU3WmXW77n94ca/Zye0DkAvX59376AIdTvHmtbx1KBfCdxUWqHlAuClg+jF
	TBfaDjt1iukFoHLA6ku3IEFolmbbTVZ/dHzuJFve/ghqowLZ1hSnWWt7Ku+ec80d9NxuH3dNzrp
	sMHrRENw65vGkctbplknE/wAzQuoFco/u+5luF4Uv0iwo1o4RpZImhag1+VcxgTF7cJv680ePLk
	TMxRz2YyMaw4+A/3ZfNapRXfhnETzxP8rPnfB9KjIcxbmlVrYdVJvVXoHwt02aZGGSsr/o0AFQH
	kVknmKyKNqvWbn8/ohuvybvczBJ100OObaOuOGmt4B+N+xFrVmLmbIZ/D4P/wXjVYsk3jWetPPA
	oNI51bz/2RvETzewvINosA2NSUwzFU2LjkOdX6q4W8oWppvv6BsUpg4a6GajuIfRx8S5XRAmuEb
	W7TeJLQrUasGtiYwmmoDFAePxI0HzVqxz9B4Nm4zN5vEI+wDKwJNe+OW+aQrv1
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr20906833eec.3.1798244852266;
        Fri, 25 Dec 2026 16:27:32 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:31 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 3/7] crypto: amcc - set up the TRNG before registering the algorithms
Date: Fri, 25 Dec 2026 16:27:19 -0800
Message-ID: <20261226002723.794376-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226002723.794376-1-rosenp@gmail.com>
References: <20261226002723.794376-1-rosenp@gmail.com>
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

crypto4xx_probe() registers the algorithms and then probes the TRNG. If
ppc4xx_trng_probe() fails, the error path unregisters the algorithms
again. With self-tests enabled, a test that started on registration may
still hold the algorithm and have requests on the engine at that
point. crypto_unregister_alg() then warns that the algorithm is busy,
the driver frees it under the running test, and the IRQ and descriptor
rings are torn down with test requests still in flight. With a TRNG
failure injected on an APM82181, each algorithm hits:

  WARNING: CPU: 0 PID: 2547 at crypto_unregister_alg+0xfc/0x158

and the module is left with references it never drops.

Probe the TRNG first and register the algorithms as the last step, so
nothing can fail after registration. crypto4xx_register_alg() only
fails before registering anything, so its error path just tears down
the TRNG again.

Fixes: f033e862a32c ("crypto: crypto4xx - use int for ppc4xx_trng_probe()")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 66831e33a3c1..d16a4dd95718 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -1340,19 +1340,23 @@ static int crypto4xx_probe(struct platform_device *ofdev)
 	/* need to setup pdr, rdr, gdr and sdr before this */
 	crypto4xx_hw_init(core_dev->dev);
 
-	/* Register security algorithms with Linux CryptoAPI */
-	rc = crypto4xx_register_alg(core_dev->dev, crypto4xx_alg,
-			       ARRAY_SIZE(crypto4xx_alg));
+	rc = ppc4xx_trng_probe(core_dev);
 	if (rc)
 		goto err_irq;
 
-	rc = ppc4xx_trng_probe(core_dev);
+	/*
+	 * Register security algorithms with Linux CryptoAPI. This must be
+	 * the last step: their self-tests may start running on the engine
+	 * right away, so nothing after this point may fail and unwind.
+	 */
+	rc = crypto4xx_register_alg(core_dev->dev, crypto4xx_alg,
+			       ARRAY_SIZE(crypto4xx_alg));
 	if (rc)
-		goto err_crypto;
+		goto err_trng;
 	return 0;
 
-err_crypto:
-	crypto4xx_unregister_alg(core_dev->dev);
+err_trng:
+	ppc4xx_trng_remove(core_dev);
 err_irq:
 	free_irq(core_dev->irq, core_dev);
 err_tasklet:
-- 
2.56.1

