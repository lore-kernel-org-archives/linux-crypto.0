Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244858;
	b=pjpJtq6KmVB+QycTHj/qMTJ4wEBQEDLoTjW3I+VG30Xr6gNccnnBdadjNmu5mR9Ti6GL
	 1/HS9JiQzSvXTV+9jlewUTAUGGyeM2WN4t8Gp7EWCOOhBu58LsVDInliGam8eHC1yjvua
	 hSmkmEbyF+peFtvCo+/Vn7pa/4l4I5zC0xBV5faoXBfAXngqrSO99yb5x4N7C/2jJF9Ju
	 VZXupZJhJT5q8zsO/MV9Bq60qLl+rD86wEH3U4ezmkjE/N6ynwoZlEBRoNHSBkIsmAuad
	 lnitrzxD0Ixi9XTz1YoS8zrmMXkaa4za9glZ3DNqmDH1LPApePMnI5O/uvAy88MMJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ILSmGhqYDtYh9v3xD6L4QG0Hy574z4tqwIxdkzFeDqU=;
	b=n9Nn38CdpPohZidwd6EV14QGihEgO2wKuhrcYCeJKWvDvZoe/S210gVNtAMrHUVH5pC/
	 ASa1uxl+RmZBXSm+QUUEirobB2mvseSYYaycXl2146EYvs7sOA+tuvcNZk4/aDDpIg35e
	 vic16hJv2LFG9i+G+FjvslwXUuWcMJHEWKUIZSGPZlwH/vBqsuRWH52JZ2b4X+ltOswtV
	 AGfj/QF19C9zRg5OoVjNBfDhdSf6luPm+NP96VxPN/M3dKSXJYa5YXhK/566Xub2SfsuS
	 Sljo06+mQlR29IVMtBhV59bSAEsQDYbIinGODOnUz8oF1JWULbbkfC/OfWNlN2BBCQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWhgidVk;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E3D606A324
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E3D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWhgidVk
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso1863664eec.0
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244857; x=1798849657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILSmGhqYDtYh9v3xD6L4QG0Hy574z4tqwIxdkzFeDqU=;
        b=rWhgidVklHq8HXYdKWhoLbJrOTja/gb6FX8RbrDtfmj+h/6u4Cr1NVvQX+1a5LOAfl
         g8+7i8yp4xt5ZXTIFwvEYphRiO+8MQRFvK2ZOp1OuhHvZsBrUVpU5/bHJJg1zNt3SS8W
         bODVXYYIc3EtiUE4AbTMcFNhmFYRdyYmhIsUrFjXztesILo6TZKtmIPrsymt2xz586nn
         W+O28m4BEJ4bF0YIyvzlNPMctXEA8jfGO499fLdIAHy1s0xWOPGxPYKGZkJVkpmB/ErE
         sWqR4WE+3yJnQYcU7P1FTSVONMSZVtbMRIOraMAhkJpWigH6DVu5Mf3ucTPF/4XMYuR/
         1vBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244857; x=1798849657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ILSmGhqYDtYh9v3xD6L4QG0Hy574z4tqwIxdkzFeDqU=;
        b=ulRlUALnzqCEtobHUWgMXPoohPBjVgvPouYmQkTLazUMXiyoQokkVcm/63bN2LP3AS
         trFuxgsGpymrEz5HHluOv6ev9osEZ04wJ43CSzVa6EnuImxBSXzu1HnAyqkVyHmQNQW8
         ybmSd2WTRl8jBZu+Hliv8fcvS1RqZkY6YJnDh/MfcahrpqtmZEhaKyL6aD/uSglVCtN8
         Ibp8GmaSqy3RgUYNMgr3VbXIrL68sIye1c52zRodrgBH67LXmIuBSUoUa471t4TSvi+h
         OfEVv+i4xUokQqEryVxPNDisfGEN9GFU/Xb4XFLlsTQgDcMDCINMU1+vIRXki51XFlwY
         Rrvw==
X-Gm-Message-State: AB4q+uFYQGGTvyLTTEYG29j8IXkORSkkf6smOK0Qt4F4Al23Vm156iMb
	4poDFxuw1hf5Ot7bkJ27mV7k0BX+PlyTA7/1a1DCPS0aF93tI2y/T/fC
X-Gm-Gg: AZFdTZeIPlFiodByqYy6ZzaKDrpWnslCClezGQR+dBmeTDHoODZze+ONYWDNDNdN0vo
	mpe3W6MqqSfqyTPp2e2sljTGVyp1hQse/3kqi4tzkxvvTFbXgsgPWXU9MLzO5gUKabRGrpm/Y0S
	10eEU6NhA7xkbXHxXe76dp4LfAjMrkGhldfKKGD74KAueKAOmuhLDCveW+fMcxUlt5dqS9nPpfK
	34/ZVNW3MnfzfIjb3M/dn774sklTrIQKKqMDrs5XVvs0ON3T8OAiG3icqxyZ9F18GxQ8OVxI7UW
	ePz8zrk4MAD3uw4dfTD8+NTVyR99d/SNCv61K7o1cywzWD8ivd3OhmLYNAnXdTZWfep+2xzl5wk
	DXd+KkNjEdGnhP1ZeJqX7w/kLFRDiXysD9KmLAHIS8XRgvyernuU36uFvOBMVg+NnxJbzbqE/je
	rvRa+/ZL570ka8gL2g7+JcBA/3TLfPJ8z6MGlj7+wUcGHfV6Nxw4P8X0ZqYVnj6AFq2vJO6QfrM
	t7dAmglDh0SW3PiDbP3m3/zujkmcUFvG1tawu4u/SZFwdpuGUirtCHcyE0xmwHNvigJ0X+FWs2C
	dmWqFVDjTpVQxSPAZ2Qh5sVRfAqN5CVi/LUrlHNh2i//XZUfONb+gzM6JRH81VdL7s8TInhMCLT
	MOpLGU3d7b8YSzeE6wzc1pZjKXN0sTkKmE7CtI3YwK1DdPLjLlVugYnatEy0VqKa+98AMjvT0IQ
	W5fABDgJlRwKss1X9R2uSFNGUhiOT7it+z/uzuCKLMckbT3qUtYYxtfURVJZA=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr20206434eec.9.1798244856642;
        Fri, 25 Dec 2026 16:27:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 7/7] crypto: amcc - wipe the SA key material when freeing it
Date: Fri, 25 Dec 2026 16:27:23 -0800
Message-ID: <20261226002723.794376-8-rosenp@gmail.com>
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

The inbound and outbound SAs of a transform hold the AES key, and for
GCM the hash key derived from it, but crypto4xx_free_sa() releases
them with plain kfree(). The key stays in freed memory both on rekey
and when the transform is destroyed.

Free them with kfree_sensitive() instead.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index ab15dccd4530..a852b5964e50 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -150,9 +150,9 @@ int crypto4xx_alloc_sa(struct crypto4xx_ctx *ctx, u32 size)
 
 void crypto4xx_free_sa(struct crypto4xx_ctx *ctx)
 {
-	kfree(ctx->sa_in);
+	kfree_sensitive(ctx->sa_in);
 	ctx->sa_in = NULL;
-	kfree(ctx->sa_out);
+	kfree_sensitive(ctx->sa_out);
 	ctx->sa_out = NULL;
 	ctx->sa_len = 0;
 }
-- 
2.56.1

