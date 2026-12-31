Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702483;
	b=0zoNe+8GIYsQAsV2zDEwOrm0ZxHRbk1jq0lRNJT27HCOZvYzeyMRd8JqUzQYT+d9zHGm
	 r0lE46P4TM5Vi5IGeCBnsbCnAQgq0bBDSF+pXjbbE4xeDurVENcC63aAAFM8ep7c3SyTL
	 ylbpilnTwAlgrym6C9C+Xd56eTXPmtFwstFK2KA2blbIMG+NYPtEvCzB2CjJRDTiXXCcR
	 1wTPKyy6e8vUNmmvolqswyIwo5jB+1rxsUo76BeVkvWAD2rDk9UQMZxPaPIt9BtgpqyxE
	 6u7sP10rbfM0IJS+rmINeuip3fxRSGapQ64OOqjI1ImSVwNmv4wFlTFAMaOL8ptD+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LR+BPr5Zgh/cHp+WExTFhnuCjZTb1tgVl0nA2T+cYkE=;
	b=rLAE5C7kizqqhWZ1lgDZnQg2sL46JAsE1RnVorlvqbZ0Cz4M0Opnw2buGcomDgqNwTXb
	 0bwxt1VUk1YeF3V+LClHbM6m7m9jQBzTYTU47eZLfh3Qg7zA5o7W2j2ciZqHtC7ymykvD
	 SSU/Dd38ndDmIDtEy8umlTtHtn61RewYtkf24EzHcBPknCwce5DW6sfLgGQZJfIExwyxF
	 qgpJfbeg6RKQ+/gnec0DGizHJDmJ0m3kZS3AcjqcNx1m0LSfT8yC7RDxaLJfgA3Pxsu0q
	 o2XRZlCl8z432z8AvdWpG541ENMw06qwaOHY8nADSByx8Pjv2tk9c5Fjr8eBFTlIWjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuiSJcDG;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2053606A683
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 07:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2053606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuiSJcDG
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7244a79e1so12818945ad.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 23:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702482; x=1799307282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LR+BPr5Zgh/cHp+WExTFhnuCjZTb1tgVl0nA2T+cYkE=;
        b=NuiSJcDGI9YsmwCWYD96ydKly+IcSNckldopGK94gCTMTlegUS3MqBzVXl/kNy98Fb
         4UIihvlrVPeTR483qQJT6S54OkYPqpS455R46VK0OWuyr5ijl5bb1vDIRDk7YWjubRZD
         FnvJf9HBbzczAALoOD79ZtZoC0J7fp7ULuC7Hw48hKsUOA/ksoszm6G1rA1IeIbQb6cj
         CZyUFNVcG2HBw20fphgP/+DgPIsObKNb9FX4pTc9gfVS1AuK14ucy26vBgN314jxI5Re
         XtEcvLR9ooqEH0+wytfayrjy5am66F+uZrdPY3+h9DCeJYcgFbUE8UXuaAWWcU7+Qpo5
         3JcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702482; x=1799307282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LR+BPr5Zgh/cHp+WExTFhnuCjZTb1tgVl0nA2T+cYkE=;
        b=BjjlmXExl3nMIh+ypm44jCHLmR56l/vdmT/rhC1jmRFkPWOnpg4c5+8Z0EH3pnkh4w
         X/cDE6tC+w2mcS0ap+6XI+IvZ1dYD/gTm0CKbUuAuyCLYWY8m9Mp7pxA0FqSMyKT3HpU
         SKh4cVGyPsvC2GL28VUnU9fl3bTQzQyesNF6c9nH446gtXgM70t88RINyfNgNJH45aWS
         1f2fIYMhHwBVf7XQ+GnTy6kEDUXmzqLV56of+Va8qyyP/rN4xlcewhB0Ujo3sM8A91YO
         9RzPFMYGHlRpc6RSMR/zprC0c6xM5eO/GmQX8mYkJ05v1d4tQTjb+oIFnL9YTntQF7jp
         OZqw==
X-Forwarded-Encrypted: i=1; AL+hErH5u4yLYziu7OmO9tzLPZvj3+R9+NSu2B9fecB4IRm21wtrF1nVnuqs42vk9csVzIO4hjV7bRjx5U3CtHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIzu6a+YMRNWNUYYpkHPPpejRcaw8Yg/GRUNNxqkEqWoRWPeQX
	c5B9tT1PhOvrhjy80uUVkhQjVCVcwmvH61W0C98nBU915csZXmS82mvA
X-Gm-Gg: AZFdTZfcypz+BvtLJYm7nJWLLDzKNkKggEFyAZNeftHpv1tMfkJlrv+I0661JM6zDu4
	lsYrhWoJPXbjLmS+XArpKrRJbStUdLms3YVwtmdAHrgrhaqXh6ud5tZ9RDjzJNLFPqmStQ/BrQC
	7reWAq7n8zZsFXvQ2Tbg5P2hlVpcbTmq7wpA2pp1wmA/f9BhCzLw46xMYr//iociX77prXW5PLh
	JOdH25fuXXL7p764IL/6Wr7T+1/LMr/nC3c4bgfq8vVeGGUeGzN/WEK4/pU5RZGHBKrA3KQ2X6F
	XeBCmMBHcVVcxaiiR5knma0AR1cZ0ScmfjVT2WIy6iwMi0lH8bpxfLDl+ay0DUtMVeBrq99/jg9
	R6Yl1Wp/+RQsTIdf7Nua3bIIucMBPUCuHgbcJNAcHlOFV6VjQQTsPyKA21MLkbF6MFaXq8GZDCn
	AReZ0BZ1UT709R4ce1Bv/K2T4GcR9sl2NNdyoNqiegDE9kpej98YDz/nfClFHZuLpno1fx3dhsl
	Xb680HS5AHXNl6lWxk9fMbRlWZa9R3OETT0t9l2AicJH1WRSf0BpoSjlIN1ul+w/2PN37gdh0R4
	M+aHbliOh9uEoTfmVpCYKLeq9tJvWV6i0QD4ERxOONTlK8E=
X-Received: by 2002:a17:902:c952:b0:2f5:8b74:47ad with SMTP id d9443c01a7336-2f7722ef803mr392153695ad.3.1798702482184;
        Wed, 30 Dec 2026 23:34:42 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm171869415ad.5.2026.12.30.23.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:34:41 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
	linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org
Subject: [PATCH 1/2] crypto: ecdsa - Reject empty digests in ecdsa_verify()
Date: Thu, 31 Dec 2026 15:34:33 +0800
Message-ID: <20261231073434.3134071-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231073434.3134071-1-wirsbf@gmail.com>
References: <20261231073434.3134071-1-wirsbf@gmail.com>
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

ecdsa_verify() does not check for a NULL or zero-length digest before
calling ecc_digits_from_bytes(). When dlen is 0, bufsize is clamped to 0
and ecc_digits_from_bytes() zero-fills the internal hash array instead of
rejecting the input, causing signature verification to proceed against a
zero hash scalar.

Reject !digest || !dlen with -EINVAL in ecdsa_verify().

This issue was identified with AI-assisted code review and verified by
the author in a KVM guest using both keyctl(KEYCTL_PKEY_VERIFY) and
PKCS#7 module signature verification tests.

Fixes: 4e6602916bc6 ("crypto: ecdsa - Add support for ECDSA signature verification")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 crypto/ecdsa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/ecdsa.c b/crypto/ecdsa.c
index ce8e43648..257327e6b 100644
--- a/crypto/ecdsa.c
+++ b/crypto/ecdsa.c
@@ -75,7 +75,7 @@ static int ecdsa_verify(struct crypto_sig *tfm,
 	if (unlikely(!ctx->pub_key_set))
 		return -EINVAL;
 
-	if (slen != sizeof(*sig))
+	if (slen != sizeof(*sig) || !digest || !dlen)
 		return -EINVAL;
 
 	if (bufsize > dlen)
-- 
2.98.0

