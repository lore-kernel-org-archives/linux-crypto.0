Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029361;
	b=qm38465pZj9dtPLxwZtucltBrzl8gWDN4HIyGxhTGgM+DeDgJWv5/mu6Hc1DjtPcuumA
	 byK7E4YQueJnc/M0SoTQhSUE/UGd5wCzBEUelCZ9q1XA5A68EI+hQ4OF0sR4EJrsX9G4M
	 9IuomLqqID3uSegHsuDaaBnfjE4N2e8JgnNSGxUiOi1w0ahg4qReKB2dEf4Y1T8n3sXJV
	 irBuyTV6gaScRdzWJ9+yl2sRKkncxPl9XZnm/hqmH25wj9deX/H6sMiTYGkxsK7A4L7oD
	 HTYgU0DzXbHbWaip6dZVFBmXdKWMepdakYURgahARC46uiOz1Cl6bQfq5s+oDwQamuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=861WN3h4C/2FiiUWmKCTxGe1zeoyqBapn0XCIXykDDQ=;
	b=ADHBmcl3pLjazPQMU5OxYzylYI6+LxrynGWvoRpq+KXL6aHtUVGiCp9iTaiPxUGdy8P+
	 MW757x2iqn/9p3994ymGe3gmdMcGD+GPkl0R0oFKe3d8XXILX7oyCHs7gI/yJdikWPIWT
	 3U4REhmKerQUmWA5P2o2731Pt1Q8+ok7erA8FUNDADV7Qy4l+MhnWsWb5vPE5CsV6eX10
	 yJqz4puv4PP1gaZp9rak0925bkQbI8F+MdpR8Uv8IEmJFqy+qOgOgp426XQx3Ey1qNxf7
	 KntBLRrqRSSt8WyUNbLDE9uboGdcVv7/n13I88NHtcoiiTEbuRCvhsIxSwLndPcXN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9wrvaeT;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA15860A3810
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA15860A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9wrvaeT
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e8f515955eso500435b3a.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029360; x=1797634160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=861WN3h4C/2FiiUWmKCTxGe1zeoyqBapn0XCIXykDDQ=;
        b=J9wrvaeTH5Zf7ko+AvBkb4Iu0Lr8GZKHPRZbtCM6wS3SiiqM7dAZz66wMQ198f/Grl
         yScpmHjRkmLfDip7pUQ3UkGJjR5BVc73cleAGJsO4FRzpyDQTjkJKH+U/rr2beiScMYE
         s1DX0pUcDBvFdgwceu3jdnlRjOfBmqD8g/rqqAj8O0blkisaDDXpdA1TfryDmj4hatT/
         B76RaNpr5yIrhQEayqYA7sk0YO28L8f5EBm+ZciNAX7S6Uy8zZTcDiTQnLzR2hJmB3Ms
         JMjl2mn5GAw97OpHr+7NmnpVsEbq3VqsFjhjMHG6avVYjPBUy98U7PzbCvPZj+ACprmS
         QniQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029360; x=1797634160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=861WN3h4C/2FiiUWmKCTxGe1zeoyqBapn0XCIXykDDQ=;
        b=HnT8OV9WctHToXyn7fqaq8KjckI9l2bphyND6l9PQImkkYVbzx1Y+BQNtJOS3kArV4
         acHfHfGkIIJRoUkkcH1Gnh8o1cGO1UF5gEFRvu9Gzfqf1dV/kDCy74eoBcSJEike8HFQ
         d9+XxBHHwDrp3O3e52zfSDxSEoNEpMAI3NGM4ZA+JuXx78OsbAU9VuK8ytkeftm8q3L6
         S3tdr6yCadcQYYabAeifS6AK9J2ma3uhIkx0xGf/hsf2vxwuPmW9Ai6rxsecYV3yWOD3
         iFtKTajJAmt3AUhZLpNYwsNKVQ/JP+qbv7ruYjYjQNWjZLBteWJXfz4/usRlinvYfI8e
         7q2g==
X-Gm-Message-State: AB4q+uESaFU2zfA/stI+Qh/78E+CxL2jnawzbtiu3kmsJ741kVisrhhw
	yfzYotx0U50bKEJPhy/FQN/luhygMg4sL3tL5Qus80W+0+jqebKpwd2z
X-Gm-Gg: AZFdTZesGUMrTjUhwFiwDguCjbDfEKhLtw+iy4rd6WNs0yQDLds/58J42D3xj5Lnxdo
	hUQvYmcSSDMebJrP78oqG40jnumE0O6yYHy9fbc1IheVPh735J6fNzF3Y+/lkuuvP5oiJRf8l+m
	WtsxfvCk0mtqdXj+GkiRTKTFquhsLkmGFUZjg6R0uWXOzI2qr86tgphKNbDvFyvu9tKxluQ1fL7
	jFcLbnd1A6nkKAM+Fas1VBaXVwKpJMxqAPIXyoaEw81f0rLpSGUjDQc/iFZbCvfxWzQ3vNtxcG5
	XNRxO4kmNY83ej4L8248Z7r9YQrhC3gcv+SBFfRz7H6DFn/UCuvQ9VDEfSjfEJW4wwuXrauxHcZ
	CGLnA8qvPqZOtwLftpWyxUnRMOmwWOmNN4whJBLCBa+/mVo2zAAcDFXq+j3rApnMppQIgwG8nmA
	3LrElkdSmOUfz2aMRB/fsvUkLEBWwwjbpInulmYUBkg43Xe/23tQCorQ5owsMUVpGnXBxvwqLLR
	ygo4vEnUbxLYE3mSqd8jxIZV9QJXt5jI3LqEIBCY7i8xBaokryFVHu9OnW2+UG7wZllSPgEnygl
	5oEH2Is87Vqb34zvrUe2qletE1NtmmFBYiSmdvm/nNkoAstgVhC9UUxJZLR9jrdomEMPYHsl8WR
	3WlK1KKDJqDzTgXXzRykER8pBeT0rZyOD3b3x87bE6U2MLio6hVeMOvbfBQ7+yM1/TEoWky5rpk
	JBIVTA2x9S3oLTl+n/HH4DIY2stP3enE5DDEDRjoxMzZIAV73LsVp393lpbl0=
X-Received: by 2002:a05:6a00:9090:b0:8e3:d19b:c857 with SMTP id d2e1a72fcca58-8e9861419e9mr103483b3a.58.1797029360089;
        Fri, 11 Dec 2026 14:49:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 4/7] crypto: amcc - don't use memcpy() on the coherent SA and state record
Date: Fri, 11 Dec 2026 14:48:56 -0800
Message-ID: <20261211224859.570943-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211224859.570943-1-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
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
index bb91b70dfb66..cb4ba971957a 100644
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

