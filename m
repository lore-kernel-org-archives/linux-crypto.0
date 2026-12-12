Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071058;
	b=0DFXUVH+z5301WwjobDOVJ31qzm3Zat1JWRRe631+SDdnimtmyeYicY9uXAu5NvgGk/D
	 5EDc6A0FEy5XgVk54EWuRX7XsJFnArjLqkeIsKTJHNaocmPtarMSdZPW5VNpKmBTiMAPg
	 BKh+vpHfQVDYflFN4mDIYkQ/f5kVjFpkTYz4Aw0WNbYngGyl+JLKnZQd47uh+cuq2s+Ly
	 V1X6ewlp8rRYzFWhF+vtGa61Kj/VxI1bIvh25LRUbvmmkjvEkS4TIBgwTzTFSdT6YYITH
	 Op1cwm1N0o6X1WyFqI/G9q4HLV2g9jHjhEB6wvENJamcIxxFFEzJoAn4MdOAehrUNnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
	b=3RoOEUv1TlxAUr8oLyCAJ/GC6UBdh157kJyU2Hg2slrXCDw/r0auf7XoJ2EuGHKRo4Y2
	 nAX/9Xu9dwcz3o8TgCNHQm0ONhg3iHiPa1x6reS7txBkMg1PgWj8GJRwjL7matkm0R+Pj
	 tSx1orx0pEVDpDRBv8cDDXYiFJenWkqpWGTm5vkP5FLHXRVE4/VLWRNsqakp3GR6rVPcm
	 FdGQ7Vk0XH5xhnF1DKLDfpUNp/WpcuYUFWuIfRTJsKeoEktBFtctJu+FNRUJ6iGr09t9L
	 xhW4/31u/IWxVAOoPoAmUyj7DSoG9pLooUa9gPn/uptxV2PnsajTwBCRwZtq3KArJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KGWIZRkY;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278F6606A330
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278F6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KGWIZRkY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1281675f8f.2
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 02:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071056; x=1797675856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=KGWIZRkYwKQL1l1d5k3IIOfyFKJagqbf1C0MQ0riTS6YDrja5Oqb2DFO4G+f11uq4R
         W/rHBEG97zdNfl+DYKi6e5hOrqwCHd8jJdiOuZyOQRRt7cC/i2BzEF7jV9wNRqXPQw9u
         3Y1f534+qSpZdvApWvFHe9Ek41BGvT/55LczMA00VjS7vnjTV5bv26JkHEDg6VnS6FIT
         vRkdSW+ZrofN9Tjoe5xk4RRHRC0e7YWehuMQgZyJaReHAWmUgiPQ88A94ksfQnmhqXZv
         ZCRqOtIdCh6YhhZcaI/2Du1Tei1jGltLoLaQRzTbh43C3ocASOvRuthbcgnmlkEaGBa3
         nxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071056; x=1797675856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Whg2IBp4eUlPF3EDvLpAstiio1ifHqFIlwsvTFjjUzk=;
        b=NUBxGJS615z9CGBLYI9Gxb9QmnPJ/awVfo0B0Xqu5x59tthUkibhRfl/lsox1mHZWe
         pqZ0a5fx2Q7EZe3JzfB42nqMbvwrN2/OL6UaI9m+jo7b3jTPxZgiY8skXTHXKL8CnUIN
         /lB+rxvFswvgvW2h2C76rk7uxwCrKbHCu4q3XYKU7fonetIBaDc4q0X/IJk/m/pYkC0a
         K8C7D4ORwsX6CcjryG2WxWCcFNMpOdfZEvlU5iArloBgUqitv7c4xdWOjIrEeA/eBBPp
         +Lu42HQ4NVARLOdbCI6dn9qyn9gg2W3+53iqheuoNLDb8BICyKcxWbEkMzK7v+RS/vBr
         PuJw==
X-Forwarded-Encrypted: i=1; AL+hErHtxQW2VbN0ZoTj9jDpFjrEqc7KHpgxQ1NfYEBSd61XGEEC/KAWmc/cz6hx5EGuoY5YH/JzqcOgTid888s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIfUe1ZIpG3IrBfCsXrUzZXOopQ8T6m4k5+JVcDMO702tqsnA8
	BvoaOQfZDzmWvsKi9PpgCGGRBHesh1SRXK71BujuRoKwO73RXLrgxlIVslJzrx8fJo8=
X-Gm-Gg: AZFdTZesVQxDYn/PPCGgp71jx9FixtdS2WKQ+bB30RAzJ/+QsY9AYdlMD1lxPBCYBew
	d3dAEds8HUnChRvR98zzD/1RmhwoFvPvGxTjdsiVXONgES96hOLw8F7kB9aqCaEphbG0qulkUsl
	sKOGLXhdc+IQQKnithg4qZwFt92x3gC/cWnRAffAlJV9drVUzcQ4rRRrIosRTm/gLRgNBIAlXsi
	RmYQOT3sgSNHTJ0bp4KwDP9yOw+AH21WuVXe0CFbzogHO52IrU9n2vuJ8PVoyqnCpbT2ydXEpmh
	39p6b1ou1S1yFBJKZB4RluPYnCumCDxJQzSEMaS9xMYc/TZeZgVJ329idrMKhXgHMFsCakHjLbz
	Wn2AhlVMgz2OsbwqbzMuM7+Ni9omp7gVT9XPQPPNcTQC2v2eSOl9aYatNWlIo1lxG9zxl0XcvkW
	8DlbLZImdfxDjaxdem26ywjiXUOYjJF2VTqAq8j4Qktk9ynTRHbkHFB3RrzVNtj0ENtlef2OrgN
	icJgSwpi5w0QVw/kcB0TUJsV6fgw3gbl8dae8U/NvOe5GXCGuzgGdYpoP2eZd09X/5rfqwDH9im
	9oQ9L5C1ywTmb6FAGz/v
X-Received: by 2002:a05:6000:25c3:b0:4e3:a4e:4370 with SMTP id ffacd0b85a97d-4e558ccabadmr1022656f8f.34.1797071056504;
        Sat, 12 Dec 2026 02:24:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e4707d41cfsm5279126f8f.32.2026.12.12.02.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:16 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:03 +0300
Subject: [PATCH v2 3/4] crypto: asymmetric_keys - Fix warning in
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
Message-Id: <20261212-crypto_trivial_v2-v2-3-5102e0810380@pereq.eu>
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

