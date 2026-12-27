Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412061;
	b=Ml2sXbwLlMgafVYKKujn1ALupXPwg2+rxk8RP+ueI2SHzqb+wKblWZU3PiuzgiWAj0hK
	 Jkd3I9Y3qxovgTQqQuH0Lj3/c3Is1StrYd1K+rTUPtldcl3Hgv2YKhcYCkk+looPNXHKf
	 82xeitZSJ04foLTUh6QvVEaa3sXVvgyWkeDGtLUrgkLduC0Sr7LQg0ECVRmX+JojtGLtU
	 zrQycBygCewBbiSpHU8rcIsV07svPxNflQx7iLxPsPb59ZmgbMUR1wgrvAJKgVo8RAJsN
	 DKybVia+PWA7gLb+j8+nJyIWny38gdyW7xqyN7Kv9jkHNqWIodOSQLQtXQZSNG0V1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IvqKhDRQrW7Zo/2KWUrLymKczRM/fU5IPU+HbBCL+JE=;
	b=WvTlmUS/Cbu2QkE/doy46VShW4KPj/jPEksCKixSPy0goBtSo4WcChO0MOevxiK6tXLk
	 1l7Xp8Y1HradiXCmm960GI8V1Qgi0R/2ZoPRvcDr4WMFT1zvrNV+8QE1XmO5IEsGyvKro
	 0vXWllA+tjRADysh/KLT/uP41VAcZEXswZ+LwG5jMWuhr+rvPMK5iYqN42uFuGZLPegPs
	 zg5zEpxLwiBlmncfjoB4aI8bVbDBkVHz8SENbUJG/q0Ug4auzF0OQMyuoy/vsxtCthGf6
	 WJjr4bQ/+9aTIotUaEHFOBgW+nq/CNPqcqXKPggPFBRDvN14kM+NhfaUugcte9lUAYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQsN6jxG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88517606A32A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88517606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQsN6jxG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so2062136eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412061; x=1799016861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvqKhDRQrW7Zo/2KWUrLymKczRM/fU5IPU+HbBCL+JE=;
        b=ZQsN6jxGQmvD/b2KR15zEe8hpv+RpMZqXzcdyd6ozfAJhGBz15YC39/HaZ+y3A1rpU
         hQSwz20UQ3A3bbDWZQ1CX1ejrV8m9DV58fsdYEzGrtNNNn/llkAHlMAyW/3VQlZxMqvc
         h86MNZ3dYJKlds7dh1U8PI4R7bNWJING0z9wInOtpB3UjWUNE9sX0NZWt+JVs93Sg9qB
         WTkrbAuqA+9uLf0egxhoV9e8tSt+I86YDBWtHdamykATNZiWUpjBvQwdVAaf+9HDVhNd
         l7wiTE4Y7mOhoLUk8eieT2QrU18Vk4WC/Fj276wtbXRpRV+BDxDCIACnKSdD9BsRPXX6
         3LVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412061; x=1799016861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvqKhDRQrW7Zo/2KWUrLymKczRM/fU5IPU+HbBCL+JE=;
        b=igmdDV0vX0PEYAD454Gd+VIDOro596/Dt6owgNuB7AXBp9fmmfNyGmkpK7KC6UirVG
         4pYqO+11iGFsV/ogNUnIdVmHUf9GMWMlspabeVyG7j8K1NerdStF5fo+Qp9snxV6lYa8
         6ifhc/cbEjS9SFEgFCBOm02QJDXLzRumh3brqsOBPYDPqX2fuXxRHO0R2uAz+D7D7nvs
         oWJWkSjenZ7rONPB7HOh6uDKZDJmjvnqbkuvCi8yE6m2WZgJwiEOj5Xm/MD/d9+VEz26
         V1Np1iJiauS1HGlVl71LxxA+5vKUmxp6BrMX0T8qBephcNpwa+GPxwM42x1gBI3CHsIl
         UQpQ==
X-Gm-Message-State: AB4q+uE7YIYXlx1dhaTpvWbN2qY1RzGhsVCG6lURJNarSTAeCRYjlFb4
	LFDaCFnE5bMZr+xWPXpU3+PTJ0RWXCsClgz3PD4iw1Ti3MubXpF6/6HT
X-Gm-Gg: AZFdTZd7t+sZwgPX8wyiZmpuHj8EyAkysWsE2AzxZYIztugCoNM3u9QH0f2HPltmgKP
	3tn78ZfBth9RJr6m5CYmYxujIRCwCdPTTXK3mnr74/7csKXETFDC6vvPfp1PYW9Fr+B2oLZ0IVL
	JIH2qUOc5Msa16uS4H5irtb4W5IzapiIOGe0vIxkkKAhT34pwdHyMBZYrH4gBTCS6TFOJN+TjGJ
	6Z/+47Gk+ICBieWysO37Z583lWjQr6z1qfS8HwzpnX1je9SwT4g+0G9lWkZ03AR+ujdRot2jJun
	QhPqhxOL7GnynfzB6WiQ3Glzg5bmBIh6v6OQ+IWmX+ea87YQDaE/Hs+v70N6vm5g3cWU+e/XJAx
	3tTElNZiZY0TwV99Ug5sVm/pxJsVtzKL4HUVk/MhI9yKgIxjZXBGlzlTzifIMnzgWB85/61U79v
	Luj/VYbkiP4O9/DaAlw7gB3RaoUsNGRMdaw/hLmXWcc02SFcOMo+CFeep62CXYOB5OLMF4MVpD+
	iWSGHX1DlvxjlRG4GmOV8aCaW3M6GQv2R5jak3EIbhO40lMH3LDSXpqA9FrOBVMFLCKj5mbfu/D
	NiEYQVNi1tz0lzi/C9WJRbDsYwE/1KGsSFAMStUmPNqUPfA06uBaJIdmj9NVosRwGMadOjMHEfA
	pxGmQrxFKHk9Mt/zy9/CFXOL3n8QHukO2L+vipKdRVgkg7uQXyuuCCeX1kErrCKm3wIdrJIvMXZ
	bGT55JZZYhMIVs4AlOYxw3UWiRgXPCsFx/49Acdj03waEuD6AlDjsllnMJY4U=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr29826349eec.1.1798412060670;
        Sun, 27 Dec 2026 14:54:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 4/7] crypto: amcc - don't use memcpy() on the coherent SA and state record
Date: Sun, 27 Dec 2026 14:54:09 -0800
Message-ID: <20261227225412.63191-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225412.63191-1-rosenp@gmail.com>
References: <20261227225412.63191-1-rosenp@gmail.com>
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

crypto4xx_build_pd() copies the SA and the IV into the shadow SA and
state record pools with memcpy(). Those pools come from
dma_alloc_coherent(), which is cache-inhibited on the non-coherent 4xx
cores. The 32-bit powerpc memcpy() zeroes each whole destination cache
line with dcbz before filling it, and dcbz on cache-inhibited memory
raises an alignment exception. The kernel emulates it, so the copy
still works, but each such copy takes a trap, and the first one
warns:

  WARNING: CPU: 0 PID: 2434 at fix_alignment+0x184/0x1ac
  ...
  ---- interrupt: 600 at memcpy+0x88/0x10c
  LR [e4f9b88c] crypto4xx_build_pd+0x1c8/0x854 [crypto4xx]

Copy both with word stores instead. Every caller passes word-aligned
buffers whose lengths are multiples of 4.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c |  5 +++--
 drivers/crypto/amcc/crypto4xx_core.h | 18 ++++++++++++++++++
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index d16a4dd95718..31f544f806cf 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -777,10 +777,11 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	pd_uinfo->async_req = req;
 
 	if (iv_len)
-		memcpy(pd_uinfo->sr_va->save_iv, iv, iv_len);
+		crypto4xx_memcpy_to_coherent(pd_uinfo->sr_va->save_iv, iv,
+					     iv_len);
 
 	sa = pd_uinfo->sa_va;
-	memcpy(sa, req_sa, sa_len * 4);
+	crypto4xx_memcpy_to_coherent(sa, req_sa, sa_len * 4);
 
 	sa->sa_command_1.bf.hash_crypto_offset = (assoclen >> 2);
 	offset_to_sr_ptr = get_dynamic_sa_offset_state_ptr_field(sa);
diff --git a/drivers/crypto/amcc/crypto4xx_core.h b/drivers/crypto/amcc/crypto4xx_core.h
index 66a95733c86d..294a57b77733 100644
--- a/drivers/crypto/amcc/crypto4xx_core.h
+++ b/drivers/crypto/amcc/crypto4xx_core.h
@@ -209,6 +209,24 @@ static inline void crypto4xx_memcpy_swab32(u32 *dst, const void *buf,
 	}
 }
 
+/*
+ * The shadow SA and state record pools come from dma_alloc_coherent(),
+ * which is cache-inhibited on the non-coherent 4xx cores. memcpy() zeroes
+ * whole destination cache lines with dcbz, and dcbz on cache-inhibited
+ * memory takes an alignment exception, so copy word by word instead.
+ * WRITE_ONCE() keeps the compiler from turning the loop back into memcpy().
+ * Both pointers must be word aligned and len a multiple of 4.
+ */
+static inline void crypto4xx_memcpy_to_coherent(void *dst, const void *src,
+						size_t len)
+{
+	u32 *d = dst;
+	const u32 *s = src;
+
+	for (; len >= sizeof(u32); len -= sizeof(u32))
+		WRITE_ONCE(*d++, *s++);
+}
+
 static inline void crypto4xx_memcpy_from_le32(u32 *dst, const void *buf,
 					      size_t len)
 {
-- 
2.98.0

