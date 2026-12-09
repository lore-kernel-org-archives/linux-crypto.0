Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835288;
	b=Qi1VMT7bXjeSuWZwF7g7/dRQWbbna95EoLsCiiFlIGQL8D+3dlclKl5RgLyZ2+5DqzsP
	 KlbQTmnHyHYHAu8j4sx7BH8QnBVIAwdsHUn/BQvhd1SvBiCdWXCZe9x90P6wLCVPCDa4h
	 BrpcGIK+EYLh4YkQGxdX3b8AaSCp6ypIEKNQnbSK8zc3L2fCmcr0fhpcYW5+xwjeaywxl
	 uJmrR6YKJ46u58+XO5x7KXE+fSrsJe41v4chjUnoT/uOjGfbgSo203naOJ5wcyQRCHeTh
	 NGmL+cjh/bPRfHr1kTS5ZlqfyhsbaQ8EpZnXVcDycUqy67uZmIUSl8SFIQ/Wo7dmjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sjjC6O11Qh228R8w8qT6w8s3MVTMThoFYwyr92TAaHw=;
	b=blluxBWpmoEET7D5SyHpQDIkw2gh5KngPJgfQtrY2bgMlKNc0c7ofsqoU99nOiSu+rtS
	 V3VmEe9HCowt4pfbAwfWbxf1Q9nc+knb2JgXUWJJkVC+j6DZ47TDJP95+ToQkVHjvI+0t
	 ++FyaYeH6R+uR2LMMiPQy/SQq0e4Cs+OpDaF3VWAVFpK+DlBzJ9yieH033bL+DefoB+dj
	 oJPcWYuXzf5hLzqXm3rMX/KdDi4J85x65tDvX9XcXAGYccNdgVOqX3qqGHiLXmI16bwRz
	 4LXgpcuv4Q0HLMwDvu1hgpP1VLYf3QhaezhhTkMhjJ6qG3h3DtuoCpVFw9Z30L0GMtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TCD4K2ai;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC275606A687
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 16:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC275606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TCD4K2ai
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8288645e9.2
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 08:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835286; x=1797440086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjjC6O11Qh228R8w8qT6w8s3MVTMThoFYwyr92TAaHw=;
        b=TCD4K2aisTx9LGHhXnA2PEhrr4P2rCf6E52CxVe9Fb+idKuyziAcYQmSU7EX89h/sN
         j4g3l3uXKRGZ1hrpF1h6t5fgNxRGX7BF0Uf1GlwH//VO+ox2tZhl8gEO7AvUxNwIFp4j
         SOnY12pt8NRhA/LZSdnk6q+iBDdkYuAk4fYCTCOtVeXQBWgA7LiM1RKVFOrEtouQs/3V
         iC64iw4InanmbmGlqe/Z4WC40lC+d7bUMqVCTJrIPJ7gihHT3cwYXSPrJPT8UsHSUwqt
         OHa7iWq3ZGjmwO6GghCxTX/OI9K1obtyf4SPlRDM6xNv011AcUsrFym9uTt8hRXWxE/7
         U3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835286; x=1797440086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjjC6O11Qh228R8w8qT6w8s3MVTMThoFYwyr92TAaHw=;
        b=sfYeB/p8jWkwRc9vVgv/kBWJPPSsSd/bKMuLN+M7ATQMoYxMxuQAmNY3Y0Cyt8wxgU
         y9rYIiEjYx5v1wG5Lg9cXU12jWbHSs4OyYhDkww/SzNTPTfGq1UYOPVQoVF4r79TwHW+
         1YRh1PtsQKByCQBsquaZGKhjUpE/JBfiguy+GQkR+t+Gsc3zvzL60nELnCwoAJfNDY28
         Vc4YIWke6aZuW/1USs0Rh5kkwEedvmqrm1g0RYtkAv17JP0rodLEELdiLX8UxsOEoPKt
         pQGLhJ8b5hQVxP1h2kYl3PlcvP9KRq3fdxU6aeTUn6kJ81md0g54d212HyHT+LmjpF6g
         CtwQ==
X-Forwarded-Encrypted: i=1; AL+hErFAQ3Tq7OOCxbtjI6eMAQP4pjFmJRLqbQRW4zI/4IV/qwS+QATI7Lq+Tf2bvTzsfCpUklMH8l0BQ9ZM70k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6dnyPFRdFs+KaLLa8dV0OKM7mEsGI+khXgp+9aq+WaL7FrEVQ
	e9HS8FMwuVQM+Ss84udBysdY2MturUEyyyr5oacBl+4VamK3LsJ3rSq1+cEqSjnzS1g=
X-Gm-Gg: AZFdTZe/cuPxXOX3uLhbbI73VGGlidG02GNDppE2+seGTV3FZeimmcIfQXBWO09JlVv
	7NAJkajgaGPyJy1iLPLdOqgCyDF7G25orog+Sux4rjKQMCIFbA0nsOTnwPP1ZdFInZMGXHOxwQW
	+pinhaA5n1/CeN3XT4cZfRye1mKPBfzfJTWnFFQhSywO/D9GYRQKQBF5kVfpPjZFMlkZ0nd3H3R
	UmTcGQPbg2K1hV5WOWYNZHcwFm4mzhFwjB9hSY5ARTb9UgLB2ig+isxB4rcDiKqXS5nPeKjrxmu
	ewH2rnR5q1LIxTmq0AlyLV16OQtLcz2VvLPk/eAvVlz/72lxGJG3iQ+lK2N8tnH7xemyDZoYLPL
	yS7wmvCVx0C6+YrRPGnoarjV08tD+vPQhWQP0AhP0qEVqY3Cc9Xt+hBc9UiZvQREIMZgiMoMO2B
	aEkAyhLw49Zd9RjZUKijhjb0PyEoi7CtiTjBGhtDroBK2xYpSjsgMUSpnj/zGWwgwzolQy8l2RY
	XqDTLHNHFj/Mf2nJtLt7sBdoMyB1DsLXom1xnkQvwZoYo/fZiFAi9//+Sy3iJvoUBUpO6v9Q76v
	56awPQ//mdOqk0n1mzzpQKYAgIlEZiG3Pf8dsqY0o0cdIIo=
X-Received: by 2002:a05:600c:670e:b0:4bb:d8fc:22f9 with SMTP id 5b1f17b1804b1-4bc0ed3a659mr58939755e9.8.1796835286364;
        Wed, 09 Dec 2026 08:54:46 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7326509f8f.7.2026.12.09.08.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:54:46 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH 2/2] crypto: engine - do not wake the pump only to go idle
Date: Wed,  9 Dec 2026 17:54:47 +0100
Message-ID: <20261209165444.627291-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165444.627291-4-jmhautbois@baylibre.com>
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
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

Without retry support, crypto_finalize_request() always queues the pump
work. With nothing queued, the pump then wakes up only to find the
queue empty and clear busy, a teardown with no other purpose since
commit 5eb32430df78 ("crypto: engine - remove
{prepare,unprepare}_crypt_hardware callbacks").

Clear busy in finalize instead, after the completion, when no request
is queued or in flight. A request submitted from the completion
callback still gets the pump, and crypto_engine_stop() still waits for
the completion to return.

Only an engine without retry support knows that nothing is in flight,
through cur_req. With retry support several requests may be in the
hardware, so finalize keeps waking the pump there, as before.

On an Amlogic S905X with amlogic-gxl finalizing from BH work, 512-byte
cbc(aes) requests take 20.8 us of CPU each instead of 27.5 us, at the
same latency.

Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index c644e20ef04c..6b439c3e7c91 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -38,6 +38,7 @@ static void crypto_finalize_request(struct crypto_engine *engine,
 				    struct crypto_async_request *req, int err)
 {
 	unsigned long flags;
+	bool idle = false;
 
 	/*
 	 * If hardware cannot enqueue more requests
@@ -55,7 +56,17 @@ static void crypto_finalize_request(struct crypto_engine *engine,
 	lockdep_assert_in_softirq();
 	crypto_request_complete(req, err);
 
-	kthread_queue_work(engine->kworker, &engine->pump_requests);
+	if (!engine->retry_support) {
+		spin_lock_irqsave(&engine->queue_lock, flags);
+		/* Nothing to start: go idle here instead of waking the pump for it */
+		idle = !engine->cur_req && !crypto_queue_len(&engine->queue);
+		if (idle)
+			engine->busy = false;
+		spin_unlock_irqrestore(&engine->queue_lock, flags);
+	}
+
+	if (!idle)
+		kthread_queue_work(engine->kworker, &engine->pump_requests);
 }
 
 /**
-- 
2.47.3

