Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=Tr3ooQbPPErp3g5eShYKGPzMqBUwWCG0Ld0fXs+jMLqUer+88nBXyoi2wpwhWaP4k5JN
	 LenCMntm9x7GXHWKmwX7SlkcpCXV5kVV+Cwdb387G9K0bStDiwdssYvys+rd/QYuceUga
	 A5tVd865XAJK1eK1HgIvd4cbp+/6iUbiFP8EplDJtGymcrVXqzWjzjHMQu0dHzRTjGJGu
	 FxEHq/CxUnbb/mhlHZK6NbgdPn15pStH77SZl6GJZYO/uXdjWs7zHG1+9jDgdxtb4CWif
	 UbEgZi+i94uARl86tyo0VTzRBw4u9GOxihZNlVnt25LZB/KA1Lc4qo0tq7bjxHF4cJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
	b=SnO7m0fCIlrt7f7+IZeXpKeliWSDTFpbDVFeeEAiIPBizb0cLv/tMaQ9tey+4b1MMH9N
	 QlYXiiRIFpcnPHMnQky5aPIvkqY4ugtPgJnC0FVukAG2FFMbrUYa+pPYOkvaD7PMLQ/n1
	 lg5LvZYE8yj8anfK4w55T3MhvhXin447h2jbs/+q6U1C6vX5sEwe0NbSRtA2Ok9G6Qhu4
	 S6BShfMTh95i2klrXNm7+6vHEL6Z0ydEgr99X5Z5dPfxUQRF0bOU3XW6tez/e/BZCdLJF
	 AnVkCkUnNKoxw09Bftq4Pfe5u24nH9LFBzO6BcaCLJl6D1XNIVqb1inSMU9VHSMrrIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aUJE42YF;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFBB606A685
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFBB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aUJE42YF
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5503065f8f.1
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533745; x=1799138545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
        b=aUJE42YFg4EFS8Kx2Ulwg408q/UIb81k7njF8nUTn4SJnDtWkY723IM+ZkEZ2gpLw9
         ZlkqbRuMX3k9FpKFR7pRycK1j9JtklrK/Vz+dN22rPiMlI738fmaAOX+eoEdM37CpEkz
         N+qldkGZr0JLkJFnP6cZqo6Wzirjvzwb8ulWRD1HBaEMDdYcqWwK3Je93OPQcFRjvsRh
         yduEiOfmJCUGe2pl4vlhedRwEgFjv9STIlI0EC3Nr0uvmiAX8oHhy3LlsuzsWdfmTT+B
         JQ2SrNeGxGgE+cyu03Nat2V51bED12CJIJKpADUwNgM0zI/19I3bErAaBjBFH2LCtV5s
         wdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533745; x=1799138545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhFBUWrXClhjD3F+IHR/R3SSU4migT1L6Uj0ErKjv0A=;
        b=dB+WAqFjiab65UkcxmgFwVuqW/RkLia8K/c3wah+gmUhwuXrtlMAIsy5WOn+1ZQx6N
         UmSb3Y1Sl2DkzSawm8RKI+4daMvrSbv5cg0JCsiC76CgK/E+Mj9OG+vtFMbSEgFZuJQH
         oO3lkVIFiV0iIAvLol9Jwgl9c5lP2CnEyizr0mpBH1/AZ/7UpA1ZVBruoUjUvZvNSjcb
         SMNChQg++7eZVfKm+Hpglga7tEwxCrgW7GmqvPaW3r5OmXcullLCyTpNQb2gsPD414Uh
         ZyddSn3BjzS2w6VPj24THVZF/2tVCH2pbJnv43ms/3OtlrQ5aHqr0xSO0NdEKVCxqbAy
         8McA==
X-Forwarded-Encrypted: i=1; AL+hErG7R51dXe9iibqT8fi8N8fUOLCVpLdf6wgMzBoeJms5uvtTMBqJRnINCWVQvel2Kz1BP7Ql7ulR8ulBvZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXO6G/+KPjmMKDGjHG7wrKwLS0/RaqvCr1zHDU9tITXmLsutvX
	RmoHHg94PNKLetEo1y0pCF5zVXmSu3sILAzDJKE12xse+PwtppCygDkb8ueh8ykCdDk=
X-Gm-Gg: AZFdTZdNQhBPBH6/iwOe5QLGCC4L3KLSpIL7s2VQIKUBKrJEmju0Td4HH3a949erTYa
	JpuRHVIJA1fEfS+OhOnmvDQS0TWtvCP87Ns7HIKdQbJ2zV+PJDpZv7KSQ9xscdyGwLR9KLJFJ4D
	3nCGyq0L9OFFkTGYNoAHVGNelBNv4xmmlaPd5/aApGuwlt/JqlbJjLwz5qDhWyH7l5+0gQhjY8R
	ToefB8PJs5exRlVx+JTuy8lDipn+1wB3rUK4uMetxcJ9AQ4USoYxAE9U894VH/tdF7lS/R/YbHg
	178inMzCS7gTftrGVSEHXk7dMPRUT1Q+4beq1Kw+sYS20KiMAGQHX2xUJbDxEGVATBysEedH/O5
	njrV8hnMxbV3AsTfbd2ozpOkv4XZnkNq/qh9LrIRvqmumpOmxtiNRqHFoSFS4LofXIT+2tBkiAn
	GjZE4F2fjdbsuBwMLohiwGQmz7zAjgHgskHdsZVbAqlzHhqTsGs9ZG2pqxmVEaCL1McqNJLqmhc
	XsKJ6EPlqeVYUcz6YAJ/W+s4DYRwBrHJWxlyaZ374I7LRXJEgqbkFoJIbHcOTS/LXE+i2+jhDuf
	bsDItWk+hk/qHxqSxkOP05/3bMi84CK4B5GvnKnD/7DqGDtsniVjt7lKiGygxsYdr5JC
X-Received: by 2002:a05:6000:41d1:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4f00e1d7096mr34238839f8f.53.1798533744853;
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] crypto: engine - finalize a request that do_one_request() failed
Date: Tue, 29 Dec 2026 09:42:25 +0100
Message-ID: <20261229084222.252318-7-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

When do_one_request() fails, the request is completed but not finalized.
Without retry support, cur_req still points at it and the engine never
starts another request.

Finalize it, with BH disabled as crypto_finalize_request() expects.

With amlogic-gxl failing one request in five, 10 of 20 requests never
completed. They all do with this patch.

Fixes: 6a89f492f8e5 ("crypto: engine - support for parallel requests based on retry mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index 3d07dd5de4fa..c644e20ef04c 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -152,7 +152,9 @@ static void crypto_pump_requests(struct crypto_engine *engine,
 	goto retry;
 
 req_err_1:
-	crypto_request_complete(async_req, ret);
+	local_bh_disable();
+	crypto_finalize_request(engine, async_req, ret);
+	local_bh_enable();
 
 retry:
 	if (backlog)
-- 
2.47.3

