Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154457;
	b=AuKJxKWpqn+EUvUZOrGw28/QU75DLN7dlaik9pBufglnSr/NO+QQs0fSu0uYxO2sUt/W
	 RYlvN0TzZuaY6J9BpIbka85MzmHpoVUI8NOJCwz7O8Xs1vRM7kGgYbsyrgeEiEusbGNcp
	 56/p98waJRKjuFYlJHUSchspPZwVrMX0Pyg6fl+f3KNuFDbjw5J1CN0Z1DpszrEPGDC21
	 E/kOGYahLCPiZ/U2i7m6+scXoku+D3e79xr0vE7DdFf8sCiw3p+P0VHtkal2HXeY1mqtJ
	 jT3YUSwhbQM+KVsfDVn/e9PvBzsj9xbcD83zn91uIvjeHme7LIrqsfNAG/QFZD4bjLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=flc7i+B2bT7RiC+2V02t5fx6XHDUuaIxQrYMTdqIsZk=;
	b=h2DeL1UwTDPAW23uW+JgY+Ee4KX9Bn+bniGXviTo1B7bAgO94etV8R8+qoUJFfqwIuLH
	 v6VN7Rds7uiYMeHA7UdJRGgdxni43Wh0FVrX99ivwche0PgRXIF+jW8nAqJ+gzEitHuis
	 GNtF4jIsaiVuo6RYnlbJYC5sscCByydf9a7z2te9wGDd0cS+Tfp/MSDzexjynBGmNDimi
	 EzGcVGt2P/knWYciNDDLKJbybgY0Y/RO+sQcRneMiKsROdhc6U8kHkcZyuCnq+Nx8MonB
	 xevnkJGi8tASs/TpeeMIjFa7n/9LgLg1xNa4eFWoeUKfUG+V7B/mxxOBalBkzwpUzEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WP+LTOjl;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05BD606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WP+LTOjl
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1164990a91.1
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154456; x=1797759256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=flc7i+B2bT7RiC+2V02t5fx6XHDUuaIxQrYMTdqIsZk=;
        b=WP+LTOjlsIGVq3vXw5+mIq1g3plUtG+Bc2hsh9q8izRBQ0B5czCOm5e4GcEl4Alz0M
         onq6aIitChSwnSQg2Mm08LN47YanevuxE/ia8Ru/OnexHVLRU5LMzDYF33TOPP4JkRnl
         NIkfZYpH1wi48cLQeMlmOR+ki4BpAt9wHmjjLLtPJaVlD8fsWQpEVWFy887KMLNKL13T
         bHovJ6P6DrwdunC25r2IuM+970rWXqJHIgaQM5ZI/M/WNHdUv44WGNIAA0E8PZL0pbd/
         ZIQqPoinm8erTxSldvr4lYB1H5vS7EDIOixcEpfIIowMJ5V2LeQlVnKjEPC6IeIe1NS+
         GZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154456; x=1797759256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=flc7i+B2bT7RiC+2V02t5fx6XHDUuaIxQrYMTdqIsZk=;
        b=v19qq3VHB4s850q66IJ8oiG8RCWuCoz+1PH1y7pfOyMtnxEdt4Qg8D94Sg3sp1XR00
         TyxRa3XGi5Egt9k3qzXo+tdH6smAhZz5JxgCBU1E+OEMhcFrTm/ZltnTst9rcQtklzNT
         q/hb2GGGL1fwSoRSDNyfmTPsBEP6xnAm+zQRURlQhXRRjPXO5kUWEVTWuqmHrokk/QdD
         Ng/AaDIQFMph6DcuEIUfQklMLIoHZHvmOgJqbxqEyfAvmr/wfp54XJc5gasKu6hy/Sk1
         s9BIuY0dFzQzEevoWsrkQNo/YRAvYPZqcdKNH5B84r+I/mqDYkdYsNDHkGhwwuKPWfbX
         97eQ==
X-Gm-Message-State: AB4q+uEiff890VDzZwoFA+2vFHrL858xBxp/2Ecc2bS6L1viRhblrJNQ
	d4PMruplO0gyqSRax8isAsCCRuPS5jR+GZ7uv7J/G2QXfObTaoctvSBm
X-Gm-Gg: AZFdTZeE/Sl8TSi4pez0xg5abMlpeainc/Gu1RNBG9BUkvCD4v0XVm/wG7o2fa/O2fo
	tKgiVzqOsgOycEv2+lOZXeFc/SRrZmsob0ywYtKuqvc7luTPfs1cnDw1X8qWxHIcHPC9X453tG4
	B1XUKU9Q7RJOrucUI8DOPzRFkf+2v8bxmLqUSfhjcg4/hdTiOM+/epONF0CLfOZirubIT6/b5FB
	G+foA1sGvhx2kSTSG/ViryZ02YUCtPOG9vL574Om119SCsnUWdx0nRTZR5T2XsJuhqeWtg5b7sI
	QT84WqNfwsiloD3FR2nIPtzNrR8LET2j0zsOQF0EMBy8NLgLECa0DRd1m+kTFGw4lESwCJRlBsk
	yQkpM4GOmEQs+CV4upQwAtR2bzFYU31IvyZST8uZlIZHBF/nQ+6jMVyK0QZaBvn/irEBDqryzVh
	xW92uSEBKXfDvygoX5wQJO9KGcscFX5zMtMbqSyxZb69yRW7R7tdJXWpNG173CNr6xJ2eR6JMeD
	X0qFzV2YEOoCBGdtAqt4rHjPGwxNhOsUBidLFn+FQ+Ee2TEnr4NziK3JU5wFgleDG04y1NC+a2l
	5wJSZAZf6nkwTSPMbs8QTkb0ylkOgRLVUe/XeFt7OhERUub4t3kWIRhTUA772ryo2Moc2DQizVC
	VpX0va0Zpzql+WOduW9SlPF7ywYbjmpQuEgAWzLWe5kMPPQ+wNnxKBKB8iqVEgT68i+fqdGHrcb
	BkPjOVOXwN793auoKaayLhdaZaJZ6afrvzv49bMDd51wpLM01D6U2gl6tAymMe
X-Received: by 2002:a17:90b:5685:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b8ea0244c7mr2067097a91.30.1797154456127;
        Sun, 13 Dec 2026 01:34:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 4/7] crypto: amcc - don't use memcpy() on the coherent SA and state record
Date: Sun, 13 Dec 2026 01:33:57 -0800
Message-ID: <20261213093400.3369899-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213093400.3369899-1-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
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
2.56.1

