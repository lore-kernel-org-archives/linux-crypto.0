Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071053;
	b=wi5avxKxJVQFEeyGYgF36Y8qnRsrmYYZeqgKM7g+9ISOqwSGvLJM+Xc7oRPSpz9+PBxe
	 qcieDx3+uu+XEntJq+T5NGO9WQd2CciB/csMQai+4Qzkshu5wuSch0q3oWFpTGbqBKmWO
	 XyQ0vr+vUxxZ+ywBnda+hMcIidwsBGeKLiqM6GKtm+pK0qfRxfE52MBx3c+romd7jLn96
	 q37c/aeKoQ0nQCqyMk7Giwrr2zgLS2/H9YqgMTfLqWHsexlIKgZuKV6wjxFbmYhhaADwi
	 7pdmjtbNcoGg+sehaxsfDWuKLcZannHdokCCU0EG6mK3qCTQthZsWfQc8KZYhDIWgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
	b=Xtg6YciQTrM04wlXV8P8FjYAu6X2GR+Z/kaHPGFWIGndsQvHG5N9yClGJ9vM5Z2bhwHK
	 M5IWLh/Uu/s83wd124GVZYzN9KdaF/4PIoFu6xzjBBl2dWRLS5QYcUuDSIPIRvPN6RgWT
	 1IcceYjN4kGzHVnWBJChNvU5r45sTYTA2zIk+CfTB/XNEW9r2dJk7CnANkbG/2iTIueRy
	 qKfUDcuBZWMNV2267SCGUVotyIUuy1w3HHPyPNQ77QCky3W5dY/5IX9VYxwzFZZwdLLBH
	 m8TtAM9k5AAAdaDT4C0CGR8KQ4CckSd6Lr6mLEsBPo7VY+0ckyYC68aabP8AMzxhoRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GeVtgjWw;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CDC606A68D
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CDC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GeVtgjWw
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1205709f8f.0
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=GeVtgjWwwbuK+KGgFYpxdykkh2GUuQ8fbL0vHUP3AoXs9gc1Pt1Ly/aCiOCy1s2uNs
         xLA+jHWIkC1Ba6USsEk5Eozo8o7CT4A8wAhkpKe0zfxnx+GvZ0J03i72ZQcNcVz649V/
         pcDFwSTfdEtG1VOyDdufb5jy/BT2xN9wdXHKEZoLRSAZiJG5WwDX3nv2YSeCetADZEjd
         hWGi03qDxprV+0pw52KxoFqWrRevF7lMF2Z2Fk+VarWjOKeCV7IX93USLkYl3wVJ3w78
         Ng8VHvFSqGVjqJVv8nFKpwZYJXmUBZHyKIUyNSWyzo3GO9nv8VCYcin7P2Z7hBljuhwh
         /uCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=ZDMtgyPGB5hGfFzNJKxiK+thZmJzPMh/3C0X5E+0FYGrfmeCPUOz/spShkc7LYCaOq
         ebhQS8jM24ygTovkJSfyiJEEe7y8k055onzWvbGWcW8gK34bC9y9CHdDoVMSrKgUF5uX
         hxJNNYXrPoEr6vuOK6mFxs2RAIn17fjjmb75zN/CQMg4RhGv3vhMHlkW7wfEZQTy2o9u
         f2zgfxJo4eFCJBlaw4TEPHKMV1S2skHIqyGtrv12BiI4T0GS86ps03vr6FdZzBi96G7R
         Md5NI19DmCYXk5hN1CkYEBV/BgnSZadmLbXXVjgz5pfCf3wWs34AEUd0/LuLntm6SRne
         1vhg==
X-Forwarded-Encrypted: i=1; AL+hErGBX6q/7d3d+DGdUBgd4AFY4xwFYOOmHOE2rUAzCYSwFP5XNWYNyvooixGly0dZld81Hi97hevOJq5u0uQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z93qf5An3VuO8qpzPQxFHusjpGtx1ZeKVjoLJh1ueINTCAJ6dx5
	/v/Y48aJCXOsW4hV4XoNoFaRWZDis+bboWLdfEgq/PPn6u04JPYtJqjTaOXtsTAI3EI=
X-Gm-Gg: AZFdTZffbcKLokYDn54/1UWUWGVgXVQI0CyBnttQeoBrQSV5BO5/m1kGhvsNwfwKXD2
	QoOjwsmNJzns/2kmaXDzQ4VJ4aOuE5M6FYzi5MTIzAQW4SVjJTELB5YxtGnPILldi7WKx+8+wE2
	1BJW9grXWIrOGmtLFRHIv8VaTLIy5PUY6s7a6pELAo6z5y5zmyN4ju9MoIXJTL+oJ+MsssUBJC3
	1Jmnazclq5awS5+1UAThvFuWktEp4iq5EMumAUr+eAuyhWrAXg8t5GM94Tl+v13nuW5JMeJBLLe
	nVp5Yv8p6oMmGomn/hlRaPXYJ1/BNjhKywzNELhHIy/w4SaVGhvC3ei7df9eu7CXXN3fs5Pku/a
	3BmMfC+0tORuCSyzXu/+H4kR57VpIuo0EA/DV+YleBOi0Fdn/BmZZV1tvLKvngbDOiuO2rSTuTe
	eSegbRp36lHbMoKxKGX8vLdL4nEjrWiRlFUqQtvyoCLTrBaXTl2KhFL4QYZXZm/MPvZdwupo5h8
	mCiCxcZ8+FBr9PBqQOn4jXO60wtUHBgzx6uWvQwU37YGCdsA5VxPXSMEsi8TDRqxZxc0igKh08D
	RC8FZiHVaQfk2e8h4jt2
X-Received: by 2002:a05:600c:3111:b0:4bc:287e:65fc with SMTP id 5b1f17b1804b1-4bc34d53c0fmr22880085e9.27.1797071050388;
        Sat, 12 Dec 2026 02:24:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm109232625e9.12.2026.12.12.02.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:10 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:01 +0300
Subject: [PATCH v2 1/4] crypto: rsassa-pkcs1 - Fix check for no hash prefix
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
Message-Id: <20261212-crypto_trivial_v2-v2-1-5102e0810380@pereq.eu>
References: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
In-Reply-To: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Howells <dhowells@redhat.com>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

The test:

	if (p->data == hash_prefix_none)
		return false;

is supposed to test if we don't have a hash prefix.  However it
doesn't work since hash_prefix_none[] is a zero length array and the
compiler puts it next to something else.  Where it goes exactly
depends on the compiler and the features.  But, for example, if you
are using GCC with the -fno-toplevel-reorder it will be the same
address as hash_prefix_md5[] and md5 hashes accidentally return early.

Test for if "p->size" instead.

We still verify the whole digest so this doesn't have any real security
impact.

Fixes: a03a728e377a ("crypto: rsassa-pkcs1 - Reinstate support for legacy protocols")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/rsassa-pkcs1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/rsassa-pkcs1.c b/crypto/rsassa-pkcs1.c
index 39137476ce81..fc91afbc7fee 100644
--- a/crypto/rsassa-pkcs1.c
+++ b/crypto/rsassa-pkcs1.c
@@ -130,7 +130,7 @@ static bool rsassa_pkcs1_invalid_hash_len(unsigned int len,
 	 * do not prepend a Full Hash Prefix to the hash.  In that case,
 	 * the size of the Full Hash Prefix is zero.
 	 */
-	if (p->data == hash_prefix_none)
+	if (!p->size)
 		return false;
 
 	/*

-- 
2.53.0

