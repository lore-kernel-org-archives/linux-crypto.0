Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373485;
	b=3ZVSIe7x9lHxscH2MH64s9TlJuTnjcKxaeq1d/FcGRI9/oAUdMOxkbwF0BtT6pQ9yPzG
	 YlyeSrIiioJBOvemqYo7A0S5l/gKj+nj7L8Cv5hQhWCIXhPPwJEKs/3rttop+k8F3zobk
	 sC446BhWu9RUyhlmPiQML8kBKEnw48JYNnuD/qXzLfQR2p9eXLCCe+eSlSlfwq/JZYYrI
	 v0qR5yWu475weulhpIki41FFkuIYqwj5aZOLP7nu4fKtYRZlthVrM1NPUcSTCnMysh0qw
	 VACi//dqhrF8JF+g0guM2sxKMxZ3h07GfqYlWmcHAVGVQk54dSaUh1ta1aLHgehb99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
	b=FOKzkBfwucd4gTMG0uis7H6zWMU+4sDWgBRNnhKXfJ226ck/hbGn0su9rZHRXFEDdwhH
	 nI3lD+xO96/1cjiNEMP/eugCaVoHWFDROkssXOtlMg3OXkrKreqKf5lexWUS2EEc4+pWk
	 sBRQSwDyL5ZSiJDFjQ9mlxRLrs11xDSc0D2OKP7IDebBitmxM7EsyAQF4WeOdiS2650gb
	 K8DTIMjvwJvxJFo/2YXfMrU2qo434mIDutg30L3s5SdvJAqCaylfTaaZpb/FL2OztBLIb
	 Onam/TFQijq7fUiBi5gWQ1ZaeNw88g4MTOrFwY8OjATZFVcBpRKC/SAWYMuLdN62q+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EiMlJohy;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CC9606A33B
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CC9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EiMlJohy
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6718035e9.1
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 00:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373469; x=1796978269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=EiMlJohyDusxmLWBuufdX5hmGoxXPzslEfi8nUS7psDyVGnBLFQdMomE2QyYmhogkJ
         mGw+UiIQptaFgZ0ZktGeb4BX1zy0yexjHPH3fCFwcbXED71OaxApeDeRYoDahZWU2dfO
         kpSw9HxUZwbc60NBFI8pmZUWXONwkENLxUIz/pFmK/A10XODK94kt06s31zEKZpfHeY1
         iZfQAGPfGv73/eg48qhRyGxHU8wTldbxZHk7cQD+8q4ziPvAkSNI8zplHqoea5SAQa/q
         GES6rGz1EJn0Vmqd6IGoG9p0CiksfXid+WHh9xyf7uixRQij8fBKrFy+fOWLQoJm/aNg
         6wrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373469; x=1796978269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LELbAojVKc0RcIJLfTD1OJKNppvhVwsENilLDurVutc=;
        b=cRLZcxjkMLOyYedDvyJMbWQULOl4SLhI0KMUks+WdW6b2IofosEwySb80U5kNk2KKU
         SEYA4+jTCq+6yZhqEeH5hTL4LxaxF9vUJjSQAGrhfueJk1LgN6Oublgxw13tORBnh4Pe
         gY/mS6lF3dYgxgIlxdlxHN9tDHyBg6FL9NXKTOUUSZt0cPaZo07kSBiXajq4IVbQX5j1
         mQHKKp1uQRn/Poi2a6k4LGTZRwh6GHzclP1bl624BIaSozLNcps8ccDbF1p5HzKTPdRL
         v43JW4S08QgCm0ICB7EJgdDMhzInwxzKEw9glYTcP0nwXp5seEGlENhugbtryJ5QVVSi
         I6Uw==
X-Forwarded-Encrypted: i=1; AL+hErEScn2bIAdtlshFykAO35nVBMnMUn04rOJzCqjpdKJtbFfECgjCUdIylMtcv5fzqtZrnu7pHd9xYH6zG4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KwRA9fnk8VTBIZxAme3+2MWEiFci/weEpR9uTWBJ7E4pk7etC
	bqoE/3fzr+0hGEG97s2VGS0+tmsGpuk3yPThp7qXJISIKjtam5/kQPGXwZM6umbYROM=
X-Gm-Gg: AZFdTZdGoXPJYCVjIy+mKW4130BQmDoo1n8AZeiaiVk44Q2twqbj+rLEH1UkSEAWUpC
	3PWQhdLS+wOeYmW50LFYAS73ZaeHyfRByeyu6DikwGbFHBEZu5dl53L5v6d2IdkJ0taq7ywnoxh
	NgOV+SaP8DIoj+qjSZFtTsqwS4u5Tz3WuNNdmQhIIi/7vdyYdQANf2YBbXiJjGu2iSirFCK3Yg6
	1hKSGj0TWsSQ9+W3YFH5A3pW3KGOgxD8oJErFsZyPdyTAHXW5bZSOKzrmOAT1vcFvJ77PYEkmiM
	r73yASf1F6QSOG68wu9FGJxFK9Ih9hwy/lFVmsn0xKl+6qyyiPsbGjcnrbNdToqBS0QW7ntYjL+
	AIBqnoWonDzACcfyJNpEVSfuHAk+jjxFoqGRLLOL9ucFsx8PdGsqJc1ravRI9usqZj+wfHl2G/s
	gsIhk2ScwYj/y2EuFWfwLgBfI0GlTYbUj8PE3DTfL7prW7XZkWCTao6BIiSVPKrSaaSXkiewAWU
	LKK5t2btDltyYXklSGoY1Ad2p28ybTkxVNHANhPSIX6BUX3Mr+yAtBJ28mSu8Rl2ALf1nUmzuLN
	rF5M2NXzof0gJShMHJA=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr25143365e9.0.1796373469209;
        Fri, 04 Dec 2026 00:37:49 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm3032155e9.0.2026.12.04.00.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:48 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:37 +0300
Subject: [PATCH 1/4] crypto: rsassa-pkcs1 - Fix check for no hash prefix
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
Message-Id: <20261204-crypto_trivial-v1-1-9e0865f6d9ff@pereq.eu>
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

