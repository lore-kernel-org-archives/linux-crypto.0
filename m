Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458879;
	b=qDvyAH9udQqi+yqHEHN499VzhTPcwU06rZdDbJc9vaehX9+7e1H3Bvz7g1rj2rcvRRof
	 3q09zIMVDbw5Nixf9yIRe8GmMlcMsOQEPUt9P3n23AIIW5R0QgPhpwSxtMaM40qTzAqJx
	 LaNUrQyKizuLwtEfHkWDfH1UUujEZqA2sMXVBaoC64Bho+RBf3wtEJzQ/faXXiO2JG5mf
	 iaj8w8CH3z04BPjqrxdXC1AlJ9fR0sBu3XqFckCgBr+lE4L/zRxGCK1brBS+D4s8aHz3+
	 iJFsrutTLzzwcZ4sSQSkEfF0jz/91cpl5s7Ovq9ltxNa8pfAo6l7uA1OlNzdxi0fVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
	b=rHBYNIckGl4OTJ8PF3ff83TJcsRvE3Xi90DSH0inKIMPFzz0K2iSPdW0Z64kXgO4QRCb
	 J1QDvGyOHqUGB5woGPkls1/fo766zI1ydRtxpNSNPrSggrQafLRUVpDcMxUteJaLKH2Zh
	 Vav3lyLhIDJU2NhdzBkr+01LmDp1TYyTvXGNqPLXkg+KpQSJBS/fDi9NkRPnTwJX2Yca0
	 jpxI7KEV5+0dHjB97DIlXJ6uj0gZNkZtDQho+smub39sbFJaTSYz4rakRI4owJLQ4U8bI
	 iK2Q5pBJ2xwNtTTAvAxRCxp2QmaeI9Lm+gf/qD+gSQ4n7QVDDO/pl3hmfutwrwMNVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R80D1t8g;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BD1606A335
	for <linux-crypto@vger.kernel.org>; Sat,  5 Dec 2026 08:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BD1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R80D1t8g
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so136340c88.0
        for <linux-crypto@vger.kernel.org>; Sat, 05 Dec 2026 00:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458878; x=1797063678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
        b=R80D1t8g8h+ccNIbVC6FbVSjfIS+6noZJEJrvrm5GHV5yZ3tYiU1cSSMSKQeaTwaWD
         EjaBGdBroX+5pPJ8lkKhY8/a6VIkOPszVjDuqtksjYwHpfn/cZXOxT0/qi4Dr2CzoLNX
         KHd7WVRZh+zBNceKwNlhyftEzMkDWsnnDpfkAU1CMhQgbUcOSg7DK8W0DyNSiI/HT9Gl
         fFn2hcDe/ebi+BbyYKKXuyuby69Dr+C8mwUriTTFg8t65JhezUzgJwi4dpas5Yr6yIIN
         nk3C0gX5tkbygsjuD6ezXBViHxzzP/hLjnVGbMI6AzS18/906T0Pz0mk1vkxJYBrpc34
         Wv9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458878; x=1797063678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
        b=it15j+4GxpoN1go4qv2DLh8h3UQusdcEyDDYtT3Ehp4hedsF+me1ANOTsiVvxyryu6
         0ZaN5PFumvWhIhGEMB1K8PTFP5/Xk40QQwvvtCyXu3EgqkJG9Hb7JsOGHBy8QrAk97Df
         7h6Wjve9AIPGvQZa3VMBXv6WXqp+2Y8ojWLxVB0/DckuSoJBXCHbmcXjcZpQcizvOV6L
         dIpv0LXw/wh8ldC1f3zZ4O3g+O9+dINJt4IQrd4Wh4ASUOYibgP3JzHOWle1//t3MeU4
         urR1FtEqyrK83hEFT407nT2rokrBrPuclRg10dVKtuZlZm0CFU7KLH/3gGBqX4/HCLRp
         3Gdg==
X-Forwarded-Encrypted: i=1; AL+hErH0dRCYEQrtv+lP74xdOmpLm4pZEHMXNzQzpE6aeQ1mzLx1LdHVGlRB9PhyyG4YJo28ZLAxMqg9Sff3FQM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EXm/oM2ZgrAKMWPjdwTAzH0KXcy+UkZ+pNqpEoMgc55kl8cMm
	Oejb4eQXux/it8PbHbtaoA95OzVRgBjjyabKm4T95w96BsgoYmxDMEdj
X-Gm-Gg: AZFdTZco9lCr5HoCBa4aqjbUG9NO+6ePXYwjZRQCrlJgRH0kNrvuCOyLSP2Kpuyp0oq
	qn2bKk3buoPyPqVpX1B06+Xdq2vxe0GXedC83cs6Pml4zEIyAnkj5dTCnGTXZHDTWf4Nm0LXvao
	p3HOLDD5xWRMu4MMzZuH+OGwrrYIc3M1ZylDg0VGqGwmaE3lTVg7UzFoP9eb5osRhrxq58gIYU1
	OxcSIugxHI/w+mXcXhDDcgzxpGy+Lo6B4qrrEDjg4rFa4UTXZ0/Lp11Ecnk5qUFQ28CGIcPuukE
	+24axfKAb2HWgQg7Iz9SYaiXeE3/LchhVQ831eQgD52oD6YpEcqyY0KwX7oQgtxkDlAzsed/OkH
	DDG+NTurR9w1UCNqG5Phi9YMAJ12iQ5+izDJjtmATtmD7MDQE9k0251LfejjCQdmuL8uboF546w
	1KmT47w+e90d+Y6jU2KyHTd74rKFfDuFr9ALBI33r0L3h6A9yjqGFDeciGESLgHuzVXh56puz/f
	FNE7Yg+nP3uYfGXozk53V862tZv2VpuDZ7CofiADCobo6+fKo7b/UJKkyTeYJWlT52SKihw1Ev+
	XwY57yL2Ws77QckHGQynxzeiRs17NSjxz/QLvcNPBs4TxGVUB7wN4piDz4uoIpYRDPNtJSUY83I
	ztWFyZPAXb/OI
X-Received: by 2002:a05:701a:844f:10b0:1a6:7a2:cfc3 with SMTP id a92af1059eb24-1b5d70e3415mr4771034c88.13.1796458878238;
        Sat, 05 Dec 2026 00:21:18 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm14439454c88.14.2026.12.05.00.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:17 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: bcm - Reject requests with too many fragments
Date: Sat,  5 Dec 2026 00:21:16 -0800
Message-Id: <20261205082116.2597262-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251182@kernel.org>
References: <20261205064109.2526623-1-praneethb2002@gmail.com> <sashiko-outbox-251182@kernel.org>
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

On Sat, 05 Dec 2026 07:02:46 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Can rx_frag_num still wrap to 0 inside spu_aead_rx_sg_create()?
>
> This check lets rx_frag_num == U8_MAX (255) through, but
> spu_aead_rx_sg_create() takes rx_frag_num as a u8 and increments it again
> when data_padlen is non-zero:

Right, thanks. The check in handle_aead_req() does not count the pad
entry, so the count can still wrap. Please do not apply this version.
v2 makes spu_aead_rx_sg_create() fail with -EINVAL when the pad entry
would not fit, before it allocates. The other sg create helpers do not
add entries on their own.
