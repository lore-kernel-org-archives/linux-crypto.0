Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263679;
	b=xOSeuySpc8nQyTnh4T0gs+J4D0pgpwvxJPavylQ0TNkQLehhsOnGDyaMjG7BdZdwMMd1
	 4n8Y1Mqv3lbxsjKgxsC4Pb4bGFoPBYhgB1EJK87qYcOCA8IUSA6CoXyc7jcnKtWv7oBN7
	 yMypyiK2w7IdJ0ucn/Kh3FhzVi9aFXEkWx+Zimr8X+8LvgFt9yziRS5h0YHJWBQMjzJ6Z
	 in13yHSuvNy3h+2mS8S04KASfhN3/05lUdAxg5Y8rTIYMOhpHLxkm1GwvFL28YJRg3yWs
	 oCCKxQlKYz1pIbtqQNLJ0FynYHDIgYya2kPW4jjJQ2bN4XXqy5D6MAliOTs++D+pNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G1zg7oDnPMMLPkGbaldczgRDAJIrfK55owtXYdnhz5Y=;
	b=oy1VLZ/7q03nILqLSLBvbpcfsYxskTTyxD+80r0ZfMODFbDje305IUKOwcgtwti3XjFv
	 rAVX93zI06P8e06S1/gqvOExGLqs6UDSFybAcsS3H5DyxJ6WoZCeN33D1Sp+oEx3Vvx2P
	 H0sSPgAEyeVp9jbtEYf29G7m6Q6kY2gutX8B9WJp5vcAD8W52+4peZ6wn44t8P6ZnY+lz
	 q1UiwKxkyqMYBdLW3kKqc8ZNyibpaqNO8mhTHptBBKkkhSqGLt2eKyPOC1yv5hgAW/VHi
	 z6BxTFUkyFLFVPpa6a32oOqOaHTvRysfVIWf0b8jzunHVl3duRRpMzAslYqQW3J6T2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDDGReEe;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE5C606A32C
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 02:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE5C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDDGReEe
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f046b0adc0so81204955ad.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 18:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263679; x=1796868479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1zg7oDnPMMLPkGbaldczgRDAJIrfK55owtXYdnhz5Y=;
        b=JDDGReEeIUciSdmNZcc4rnQy1EJurtJbs2e20/TjdRFzajyjLHQCsh8o3shnEqjQ2D
         gxV30SHIVRU0v4qvGkIM1QVCz0h4euldp6dIpAgjmxMd1bknR+igt/UJsRzd42itbBf9
         jR5AAzDEGkTw7v1TM77xGdzIJddV/wRh2QCsgGD1otDYV9/xsTvFW7BFASuf+ERaf/gV
         YW907oFXwOW62IOD7xAx7ywygdLIgYUUG2Uov0Ku0NAYSvoia5KyzoSzVsoH4UGOAyx7
         lGV/2CcBFTCoD72HXBJnj2YckT9ZCMMAcTwZoqtu6eCqDQgtMryIWMkmswHyB+SQBSsC
         wAGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263679; x=1796868479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1zg7oDnPMMLPkGbaldczgRDAJIrfK55owtXYdnhz5Y=;
        b=bPYy7wEpCWMMXNAFLnaCexBAnunjzZEr7aTtibbe0VZITCVHdD9IkJEPyI6bB2qjSl
         9iYZe1RCvA735z60VcLrSeHMYLuJeTlw6sugbOTe/3z/iobmspsvrPVnEkg9hCaAj9fR
         UnaHzr8pl6omgAsmZUzDKgixBPqCjn41MNnqmScag/uTGksRMNh+C6qbw+9M1ulB2oFa
         JrsPG9YWu9pDYIgfXxZwB/p5fxCR1rX+y0+1rKPJ9xr5bEWWtUnoL3cJNfari/Yy8DWv
         1gKGJ1yJSHMMFHR/DlOwk96qf5PdtzwOxSu7jQp2x0vUV+leJhDLmVpNH9zLnVDDRbVq
         mapg==
X-Forwarded-Encrypted: i=1; AL+hErFLwhhg8F1Pd5oF74BpLnFewrR5bnBfwqOr5v5ba8e0vSqpD/1rReLD7t3Rmg0VHaZ2+hz9jhcWqhb6GmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X79VbYZ/u5DETGT151utBZbmutVb3LgHvERP4q7x2yNsD+qik
	h9x/GdiOQWEowMUZHKndmcOLRBu5XTnvvePfE1gO4eOP4wcygyFBVrWh
X-Gm-Gg: AZFdTZeQl+HU+2NgLuwDlAxWDQNL5wq1IGt58Fl5qd0PaPiDMgi1Gt2LPR2pxzm4Qeq
	87CZOnc4pN7qO2P148s3kYaCgEPUB9g1KXg3xdM5P75WHo+KwZPzwNZXGeaQv/eImcV7xG8jas9
	nYnWQKM4I+D7cp7dUlvJhzSe5eQnO+QvP1yAam68sn3nI7VWTS803CI8K7ykj0WeaW2LuCx8ilE
	ORxt/2b+k6szGQgS2bDBa29Bq8cQwUsCS2VslXqfS5gGCjUa7T01OtmeSpFipAP4nP/SAa//lfB
	NcJgK/xWo+QtWmnJFspQaXuiBLrgRZhyca3JrPcMvdzuzIXlySrKXgVSz7P2z+lejN6F009u4KI
	mwHFn+6gPyoV78gDzfxrTigf0cGT5r7hw2UBD3CB42EOqUKiKqQQQu4vQKrymPDdPT1cp///fe+
	IjRN9LcWJeogJsbgkR1bFgldBjjsUvfp6f3tS15ik2k5ee/5w/q/C0FJiLXZi9XHNRFFsAWZJPE
	3BxTwjuDxRB5zrCF7er+koyjF9AxILb1OTeW+bL2Iaf12PrggAis+BmV5Hdg5SgT7KwOEO8tZFX
	2y10UimzmfT5r7bzeaAB1Vm7wH5vWurRB+/rGRvBQ0YJ5S1HHia8UGn1//nr4MujFVRVZPw57N8
	dLVBIl/VWXK7mJEOt6af/jYdBmW3RoDLsV7AMI3UxVkJkMr/OFYfP0XMYNkZ8ToNAU6Du7jik6A
	B78w==
X-Received: by 2002:a17:903:2442:b0:2f0:2aca:6795 with SMTP id d9443c01a7336-2f040ddd6eemr401369565ad.18.1796263678620;
        Wed, 02 Dec 2026 18:07:58 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rosen Penev <rosenp@gmail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 6/8] crypto: cesa - put the non-TDMA hash padding behind the data
Date: Wed,  2 Dec 2026 18:07:31 -0800
Message-ID: <20261203020733.260995-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>
References: <20261203020733.260995-1-rosenp@gmail.com>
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

Commit e62291c1d9f4 ("crypto: marvell/cesa - Fix sparse warnings")
changed mv_cesa_ahash_std_step() to build the hash padding in the cache
and copy it to SRAM, instead of building it in place right behind the
data. The length is advanced before the copy, so the padding lands one
padding length too far, and the engine hashes as many bytes of stale
SRAM in its place.

Copy the padding first, then account for it.

Fixes: e62291c1d9f4 ("crypto: marvell/cesa - Fix sparse warnings")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/hash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/marvell/cesa/hash.c b/drivers/crypto/marvell/cesa/hash.c
index f6894ed7c1cc..6fcd78427b71 100644
--- a/drivers/crypto/marvell/cesa/hash.c
+++ b/drivers/crypto/marvell/cesa/hash.c
@@ -253,7 +253,6 @@ static void mv_cesa_ahash_std_step(struct ahash_request *req)
 						      new_cache_ptr);
 			} else {
 				i = mv_cesa_ahash_pad_req(creq, creq->cache);
-				len += i;
 				if (engine->pool)
 					memcpy(engine->sram_pool + len +
 					       CESA_SA_DATA_SRAM_OFFSET,
@@ -262,6 +261,7 @@ static void mv_cesa_ahash_std_step(struct ahash_request *req)
 					memcpy_toio(engine->sram + len +
 						    CESA_SA_DATA_SRAM_OFFSET,
 						    creq->cache, i);
+				len += i;
 			}
 
 			if (frag_mode == CESA_SA_DESC_CFG_LAST_FRAG)
-- 
2.56.1

