Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373479;
	b=mdgK49VVq/eSWl4bZ9qSpVG9VUbEet5aIdZd2xkqcpfhlQSjblrDv27cZ0BUb/dEt/sm
	 qF2FCfmi09KJbDwioyGq2nWb5EyEMRSnvjWyfy3pUxm1CsZn1VNgCJLOEdv+3+E2EUTBV
	 D45R3DV9HPEi2h91OGYxIggZhjQt4TqZD/xPtUBb2feNHG+71pNEGT68E6vCl64WevjW+
	 tOr8oZpytq7q02TN4eNncf/jpvmXCbqzfaZMGzzTEcb6gPxGk5fajuTP2ECNLAB18tpaj
	 A7gkdNzLXxb90rQJ0GP/kn1q+KxUMgJauOVCZun/0h3xBY9XuumBdMkyhtAOxkCWctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
	b=AunipTIJ3YWTlMT4KCoxnqv092tPkcvFkV+ssiSRF1csE8X3JLKsbysXDtX615NL0xrS
	 Meoi/ZAKO7Kbz3YU0bXnPOcgqdLzK8LAfa6FeAs4Sngg0O/yr5LnHwOXcRWx5M3co+/aA
	 pz554/WFyAlXgpCW1fz0PJUWrxqMYHijP42TDWTfQyCJCzE7wJhiQevb762kTeAYvZulD
	 lisaAhGnuKJR1j+zu5pVH8+CqEbxdRabYPNXrk1bjKfOznnQVq2NGIUQbiDeE6OdNNvro
	 agceQ2+iqnSwaT0vB3Go+IZpRLCUOPSA1p2VjCmHGLtLXbpuluZtg5N2nULcaS1aETw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=G0QPoPju;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F53160A2600
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F53160A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=G0QPoPju
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6010705e9.0
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 00:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373475; x=1796978275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=G0QPoPjuKyUA3bxh7tYNpoBr8RqZcwZIetSPKh2vqoL+CuuktJrCv820ceqUWI32I0
         F++YHuYoe8Fy2v/GEA3t2aKJT3Wa0Uyqx2o+N5w5KyzQdFqwdSpxMRD7huMY1IVIKeZ0
         s+C6/EwKIkIhgdAI5RCjxWBX7Lqfp8oj2q1I6Q9HO8SYV0JuRkhTA15IQL0/VHnI4gqc
         PX2JUoBrKKi5BDFMZ9Nyi5i9VEbAOBwAc7oPVTwg/ers6auSH8yBCix6lxg6O/leVAl7
         Rg0BwipjlO3e3XC+MCBlPlzOZpathWercLqJ6S2orvz1kd4rH8xZCq5okWhuBAhOH8jr
         aTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373475; x=1796978275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=R1oehuR7FQwO17S5J73/PVsmPavR5OG3r4OtiDMQhNTMiQVtYDISv3i28qVsUZKzNN
         kbp1sUWUiZoMTeAKi/7S3XnN597ygYUC87WWTJTdJqG1U3ByCcdwqYKwIQfd8gSvKLUM
         X9TV+aQJdcGRGmOkhf69tFi5eFKqSK6sGzLwMFu5WSl1HJlzxnBAoQeHgIXqpY+MCrKz
         myao7XB+KTu0/kUPvrvJVKNYaq0dFkrYYCI29Uou7G/TJSU0CMq1LU5VyNIX7nePJind
         KZJwKJyoWt9XSTf4tNavwJtlxggAcL9M9pj3Qdcw6v/297ZcHlmAK/ycjrmmuQ4EyDDb
         mO9Q==
X-Forwarded-Encrypted: i=1; AL+hErE/bIjkeJrf1m+i5L/gqNtt4T4ueULwQwaJYgPw5hsNU5wPl7ULrk1OUMqWABiqlIdA1np4xPKgY8aWHwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eIMDeOWliNVcC4wKO4T4IWzNi6bzPmG1o71WHHZwv/V1bplMo
	OpEhXBHUkmAeWgk0S8Ezd1yTqAbdL0UmISJW1Sy+lsmu7uCWc3IVvOITL9vR6mTFN48=
X-Gm-Gg: AZFdTZdAmMx49bMxiUYkbxa18CKcS+FKQKd8S2H+yr+0MTfFFDOJNc/cox1RlFGtL3w
	lULbc3B2DrvpHydpqumIH8gOLxW8a8oxQ4JFwhUKCF+vAaiHXMhUJxvcWVDPm5OkfE5XRV0H6zr
	zFYgDZu9sPfwRZqQ4LGXvbLIEQF9gZXpT9bSKNghwKu1LYSw/BlvT/sOnZC07ecOKStSaZe6fni
	Bi56ob9frewsG1PiD66trEUDNDthzD9gyCqUax0f2ENC0c/Os2MSkpIcQMlmPfM98bsu8hOWRDb
	rp1FXUqve6Vtg4jKAsgAwSKtzci4/+oKdSg7afNNXnKFPi05KqCcA0XPUraolM7hR0AT0Ydqp3T
	eYkNIMRN5FDFcOu7nbIEPId1+736/yIvtcbSyWo/IyzK/+bjtBtRvg8W7xR/F/I3ffTCwb0FaW9
	0QW6PCHQjJN+axFYufk2Nx2NYxfqre9euvyQG3wE2/2ekOygxWDC1NYaAfO5NVkyVbl80l5B3YU
	MbvWF/F4K9UhfOnTW34TNKbi1fgV53N7MeZGt0G+NlaAiJ9DXnpjuZSpt4wSNIWjZpBXymXRWcA
	VCFgS7dBYD3oeYSKkhx5gQLJOVYhRHrI70ELtQju
X-Received: by 2002:a05:600c:4505:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bbeb8d54b0mr23364695e9.32.1796373474917;
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm27780055e9.4.2026.12.04.00.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:39 +0300
Subject: [PATCH 3/4] crypto: asymmetric_keys - Fix warning in
 pefile_strip_sig_wrapper()
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-crypto_trivial-v1-3-9e0865f6d9ff@pereq.eu>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
In-Reply-To: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The order is reversed so the error message says the smaller number
is larger than the bigger number.  Flip it.

Fixes: 4fc5c74dde69 ("verify_pefile: relax wrapper length check")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/verify_pefile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/asymmetric_keys/verify_pefile.c b/crypto/asymmetric_keys/verify_pefile.c
index 23918e3dfd47..18f5183872a1 100644
--- a/crypto/asymmetric_keys/verify_pefile.c
+++ b/crypto/asymmetric_keys/verify_pefile.c
@@ -148,7 +148,7 @@ static int pefile_strip_sig_wrapper(const void *pebuf,
 	 */
 	if (wrapper.length > ctx->sig_len) {
 		pr_warn("Signature wrapper bigger than sig len (%x > %x)\n",
-			ctx->sig_len, wrapper.length);
+			wrapper.length, ctx->sig_len);
 		return -ELIBBAD;
 	}
 	if (wrapper.length < sizeof(wrapper)) {

-- 
2.53.0

