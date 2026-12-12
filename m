Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071055;
	b=i/3UQ0qzRvJyV4jN79TD8iiwDo0Fhh0NOMoc4Gx8eFeQ2PK0/GDuWODwoUGpEr7XA+X4
	 rhs4qazNWM5DyAeYOC4vgfHfXbQgTsI73qzjwoxgURC/wbbtHnIfwc3rFQCC+2VlHE6Tj
	 SAvIB+tt13aQfB/Bn8/gL8AfYYDXN+hFae3WD49BY/7RDtiplHZ7pTAjg3Gbw3OpAaxD8
	 fuA6dv0UMYW3nGdsQzphivEWZm/TfT3WfBdadvOs3C2Naj+MAZfk0VaGUeYkSy9PTtbAA
	 nPP41k9N0Ii0YiPYG+kqVdhWZcOiSks2oBffZivGi2n6aZRb1DJrUq72Wbz029XoFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
	b=1boZUlGOMKPoS55GVGP4LOgnPwlzRXa9/viQ034A/TG7Y0tl7IGTzXJjUZsmkguQqRlb
	 8R124PaZ5BMtIfujjLZMF8v1nCC5ajrnFlVV3oPM8AuFrJ+nqvs/pIaW2yvdFYaquzzgK
	 S+V16wSxdNSKIF4rYeFmZhydCV0sx7GR1UE2CINcrODqjvUSOY2RU5tvcS3ELDtGXx4Uv
	 EEfJaMxh82aydH9+8n50upV2MM7joXX0hNa6htq9nppT72vhpleDsxct+8KAHc9G84wWs
	 FQlukU/3p46bUqHWnRWzbDS4dr7X9xK7LrSwe3EVJIJh58dnhDssptXP5OpsSAlLj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=W4EX1vg7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B57606A325
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B57606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=W4EX1vg7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1068724f8f.0
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 02:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071053; x=1797675853; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=W4EX1vg78zYPEiiRfZB6QTzfWo6kQNqpDEXOw2lqmTfcT9T5IksB6dj0vjZ0U3hCws
         /2m/CopX/juKG+kqWZJdeFHXBI1YueVQClPJTU1fO57O7lkB++qzJJ/9nRNYWGDgYft6
         ZUzGmtz4oX40fyM/V+RJZHPSfliz7SMJPASdS088v8CyilgJ8zGYta65EUhIpP26vpGr
         j3rHhtofULhPH3PUPo3hWwAN1rZBYJZMorKq91rbfcwTAHpr5FfnDv0snxv4xS2oPWH7
         yFbbJqTybwp32efetVur6H77+UipPdXhDq2KjmrD81ugAK1byy3bTnAWkRIubdhviReE
         iKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071053; x=1797675853;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=pWSonsf0oSNHduo6lw9MNoEkRJJy1nvOgMAwuvDg3UpYLkF/U9Sb+ILCuSmKo4Wa4X
         xUxamrH5vhzX9zAt0nvrW9kZSwtxx/qaVYFwO8SGUdF28msSpyhkntPSJ6sDf5C4lyql
         DFxuY3lKOQM+QttoFoHd+qmD1idSd1YvZvS82PfuiWrcdA10h4d9gymtBnjGkawHhjjZ
         TCjTybJ+PdDrSGNGAumDnOYowIAezWkWOzx4KS8hhHfHIYlU6+oXIOSCUCZom8EBid7W
         AV2Hryb3qYz6geUj9spih/ZhqUBsAM1wM4U+HJwSNmt7enS3Uslmt9z3cy4kna8QuzAX
         mong==
X-Forwarded-Encrypted: i=1; AL+hErEXR10zqiYe9O/ovV9fhFjJ391b7KlkdyBu9reNuvEKhh68NV2ceVs5VORNX+c1MiuUzUTFLSfvjHSBRDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z92bcj1r9Wven7EmAg+uPHQIG0Nph4X1LDnJLdcxxKlBGBdde7q
	TysM8zceZERPXArQRABjnf7KHlNoRJt/1SXRAkWekOL7cICDgApe1UD4O9WAHGC9jbQ=
X-Gm-Gg: AZFdTZd2K9BuN6fYY3gAFLnuCiuDh6eZTFCTLffl2Dyvdu9+gfUwaBtSQPxF2TN9ogv
	xXSnFX5uMvp9mv/KWed027u9bih4f6o4H8yOoiyA5UXnSEfnxPXmcD/7htdboHE4BN7dlbfExxw
	p3UOsDK9sD4civ9dr+0Exxct1UaZbRFmK03yzZEyEjlO5LyhP1cTbHx9lW45A31sNHg2p/+b9CK
	QYNQ7wXU4hoFQGWWmqJDFC5TQe39Xqmwx9jqu+xLIYEstw30zEv6SlZyjQvnI+iFwXf9fEWVxpP
	q2iX/cUijP/mwr5NDuSWLG6KRL3gLdlxb7YVVemcmg5QPJxPgIzaID28+q0iNMEmtntxh7CckCl
	gQev57WBbs+Huq+kZWA5qZMu6v2UYbwt+2RSYZwT1ZwvOUN5cyv7VD+Rf32UQkyFemZg44tdCwz
	oxXFeuBuMCgJcrFPsTTLuFiFBQFr/3ejSxqIZ6HdLgOpg/eMO3BG9TeX6C8zgYVIIk6q4ihmVbZ
	DAHHNlosx9OCMOrOX6tZGv7JiVf46Wk595X12pSSSygny5gY6aEdTH+EDTFkuXAQdzk+beF9cYd
	VubF5KbfLez1xBYIrQss
X-Received: by 2002:a05:600c:3b0e:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bc34d44daemr22516255e9.6.1797071053347;
        Sat, 12 Dec 2026 02:24:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm87299925e9.4.2026.12.12.02.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:12 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:02 +0300
Subject: [PATCH v2 2/4] crypto: ccm - Fix off-by-one in set_msg_len()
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
Message-Id: <20261212-crypto_trivial_v2-v2-2-5102e0810380@pereq.eu>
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

RFC 3610 specifies the message length in section 2.1. (Inputs) as:

   3.  The message m, consisting of a string of l(m) octets where 0 <=
       l(m) < 2^(8L).  The length restriction ensures that l(m) can be
       encoded in a field of L octets.

So this limit check should be >= instead of >.

Nothing is really affected by this except everyone will refuse to
decrypt your data.  Also you have to be a privileged user to hit this
bug.

Fixes: 4a49b499dfa0 ("[CRYPTO] ccm: Added CCM mode")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/ccm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/ccm.c b/crypto/ccm.c
index 916441e4f2b8..b7ed78b7a168 100644
--- a/crypto/ccm.c
+++ b/crypto/ccm.c
@@ -72,7 +72,7 @@ static int set_msg_len(u8 *block, unsigned int msglen, int csize)
 
 	if (csize >= 4)
 		csize = 4;
-	else if (msglen > (1 << (8 * csize)))
+	else if (msglen >= (1 << (8 * csize)))
 		return -EOVERFLOW;
 
 	data = cpu_to_be32(msglen);

-- 
2.53.0

