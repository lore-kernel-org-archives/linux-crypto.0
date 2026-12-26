Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244854;
	b=ZUokyd2pKJsIUwFs9q3e9hOf90TcSm46dR+GFTwFSAJLpwsQStHEudO3patiJndqc1Hc
	 1IUAqhVbfll+eL1hoD/zzw5jqEMWTS11hUwMgwJgN8rl2Tk5btvdaFb1zIqyIuOO3x+jn
	 SmhfnwjlyCOIqwIJUY42qkLnuC8/ylf6m/LmLi/WefUtpGIcwWBmabAPZrhSctBa3M3dG
	 tCkbTSFZFgpy4p321Px9TjUbrVgq2WyLXfvDMOwoM2gDqHnC4udLs6iWoQ8tPRSyEW8y6
	 IfLCQTVNLKd9fFPtHnYCiY9FmYZUi1/0XFm7Z7yQGMUG5P49ItKNz5JbrgpU8l+1dGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=flc7i+B2bT7RiC+2V02t5fx6XHDUuaIxQrYMTdqIsZk=;
	b=hrxoeZl6vn0OhJhhNejKZ0X2XeQMvxPE1T08h2jPHNKEtfY1GJeVQ3xrvigQgmAzQaKv
	 7Mo3AhHK4CaygHXVK8R3Y4aZAWj9U/oKWXlIk9WRMH6NZ9+pu+5IKwH6tE5u5P1cxMvdK
	 bUiwbvZVQCwd6lXEhSH1X4FHUBplwfRBH+X2BdJk6WSnCEwqcAwHrzzd7wazGACGacqqh
	 FQMmhXPip+ze9XNa6q4AjASFhkdnSTV1tir6wnEqmlkX1e92KqJYP1LXtgGHaF2KscEpI
	 b5w5klJx5AxJwcim5kpdR1JMfw6NlQEbdqtIFbWyuXn/PVzB5mDzOBaIVOKfDBc5udg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETE5TI56;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA75606A323
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA75606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETE5TI56
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so4554314eec.1
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244853; x=1798849653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=flc7i+B2bT7RiC+2V02t5fx6XHDUuaIxQrYMTdqIsZk=;
        b=ETE5TI561MP05vb/YnCGtRv9wWG/YT4n1JNxtMc/MQG/jwE98sXnKxm5k1ROyMGhyi
         TmjZWCLTI88BSbk5BWpk+Ax+gqYrhTKfHLsJeHwvbuUulI9NTidtg8Bae+HvAhIl06bZ
         tDzYlPQTeshPjuthu7teO5Hf4l91OaeGgiDrCL1T9z0cYz0tjG1VXCLm8LKXcxcVje8s
         0I5QYgjyktCEaO6ZdUsv0jzSXala0TdHf2f9etL1rRuqy+/d1+ngj3dN5wnPasYO0kl/
         OjKJSGzqrjLsoxFsG9Xb2E9k6Q4xMMs4jY4E0u44NOHcb0WOHJaaR/564oDLSVcG9Xcx
         eINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244853; x=1798849653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=flc7i+B2bT7RiC+2V02t5fx6XHDUuaIxQrYMTdqIsZk=;
        b=sv1X47PCyJCXq1MwaN+19yfSwV6iC71e1yaLMjiHXP6tQqajFW029uJLLTtI+2fEr3
         EscTok1bnV8GHAZh4lacS3XIKGJfBCh9uj9THiRSELoQbO3oSlKhlhSrZ2TAfS29hc8M
         qjl5ai4+so++5oVgU5TK+cLoOE0uRyenpI/QGkE4EBQ2NAUTZmHz003JQkK77jOgKtKr
         QGZFZenXYvGcstkpScjVtKaGYbpsyyr0nwOBD4Qv5MnOoEKrcTDkPELvw1c9OCgNQx2W
         sEpMXz4q2/nTOSBtHFd4qO6ie9GCOw3q9o6fXysW9HKXpchRp9OtAENeA7muvgQVsZmP
         rvhw==
X-Gm-Message-State: AB4q+uGvBj0gn209cOZIQv0hfeLcBLxA0lgTikXBNuHRHAYMRH9OqUvs
	RF+cVOBUT9ZxuKOqs05fRjIHJtnj8sBQbLfj6AqKIZakaLTRztwyW8IK
X-Gm-Gg: AZFdTZeW9UdgRH5qsJF5G2ryR9dQ8FhviGrozkTvCPxrYbSbMVyRvyyUNTrSPzXX07K
	w4uqdh6/wuAUvUNjS7kGYSH2j4QilAVgnR48UJkTlZM+VLsLUfAW8YTVPQKD/evu6qQ6uwTOzOl
	VmYD0sDiLejeltDRHhov0lW4jiPd9/q5hE4/2aUblC7NDSmEbtDw47jHaAwiurKipCfP/xFjBX5
	hh1AUPAPlAGhprazYJzi+nELs10uDIgkH1OjV6x6IgOBSTviyzBpWiEH6TAQW9t1WlZ4VquNeLg
	4Z3bhMp2A/XvH0A7qiym/40MrU2TTF8ZOFUwR93fz5Y2QHscpYU7JBlLKP8VHHEeQsNMs1rUCNt
	cCZffXM//82yfrvB+C40ckfmHNYbmhbFx99DriZsKlJSSuW2EhfcqHW7Ow0rYzyJXQXAhQOd3F2
	IbvgtNv0MyTpV3PDGqspNbWqc+RjFtE5Pvuf651a6jGV/WjrM8e2Kyjxfpq6HBQcNr1heYTorgS
	zi9YyI5YSYQnWQjEFbmgeigV6DbdHuyy5LMf5531fB6heZw8PWDmJY2jipqQwQEqLNSoDE3SzqH
	I+SE8xyb76jNna6dslD7a4fAn8V9L6Yxz7D36iCwAI9eNgj3J2rczekYv/+kW/h1yFI66vyCswk
	b8bBYbLwgTy6iFWGA5Hn9O1t8eytqJpL7r/29Fp62+VH9ZfdvjuS2+rg/s+rMdEGIWE9nDygm75
	nWshcY5S4ZSVOIP5gVeVXQVbgpQ1YXbgY1vo85dEPuuhBIH+xkUqVbKkAc+AQ=
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr18367550eec.29.1798244853339;
        Fri, 25 Dec 2026 16:27:33 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:32 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 4/7] crypto: amcc - don't use memcpy() on the coherent SA and state record
Date: Fri, 25 Dec 2026 16:27:20 -0800
Message-ID: <20261226002723.794376-5-rosenp@gmail.com>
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

