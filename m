Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990909;
	b=DltgHqvsnyVaRZXsABtU6i5RDwGZ0p0PYz6dNbnl6QTu7fNivRK4lxM9oYsYD+kW0aDW
	 5e3pg/7kErkQvIA9hJdlzo79/JBrBG0OSrKxhKWg+jqqMQcJv2ZTyCeBu8TodgdZD7ogq
	 xPL3MQzbV6m5/2y8VfAWRc2pSrgMg75r3XANnwYOlumPAOF1W2WY9XOTa3XCKV3pgSnni
	 eneJs6FxR6S30h8I4T0KPvs3O/5GBgMRMHvTOuQRgdUqFrsBt8+py1qi4j0eQd8y9cFYF
	 cjPxbZSqqhdnyNfk5mQZuSmRlfQNKnQouaztICBGwNnVf10DPae42hHpnvuG/9sL3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
	b=E6MI1cTmtRMYZSi+vqPFDZWgTd3mrI5mfzSrYYiww0aFWF7D1R2pqgcgL4A6tUvv94fF
	 MapW/36DVBLaC+U9dv1osQYCG3ToVMkPL+VQzJQ25dp9U41Aj4yDPTpCs9VdOiHdYPnmF
	 RtSQWkJFM5p4cYhh77EHxkmjtijcPCQuOMPx3XD6WmQ9ubeCRS0K4ZyQhqf7d6829B2sj
	 lDLsX/GLsNAUTQP/CtBmmrOsW0CagDNuV46N+5cqRJhnCFypn3M0CEM81BdzOifVg2j4g
	 1lBpyJwRndOkhGXWHPRsZ5MGd8A8lcH9NSs/0AXcL7slCeF2BF8u8PlXx8S1PFIaZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWe3yTcA;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A22606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A22606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWe3yTcA
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so2033117b3.0
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 04:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990908; x=1797595708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=uWe3yTcAdE10AVxPRTPish+M6uND8waLHavc0UA0ClUf+c++lrawg9rQHpPcLgwwLv
         fiPt01BrsJAljdBo8LggmMWGtUsOwUQsWOM9QIy68R5drYoTeOGBYOZ44LLJFz+vlfjx
         ejZfAwvr4BqTYFdFs9Y8yamGuU0GYlw4TyqOvUw7ffC+NoX3wxQDupOH3jxnJ2Slk5gG
         4NVhVp5TW+IF9xBGN2m7XFZNkKbmkklfl+k9M+jH1w1iAoXFimpnqVc/HrurcY0uwUxB
         b4do5qn5TbZh8YH2QHpUYy6tIxHulAcz+xwYC1IU4+P87bdE4e5o8i0i7+faVfo0VHIY
         UToA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990908; x=1797595708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=pRnqtu3wGbBtHkFcI7xdggYdRVJYeFBmpI1s68IO77tsXvZ9IpNrGCcsSVQSlOC5jz
         51I20qVGlu9Kk09DwuXDkZSMHYLMd3DSKd7tLECERjA4vX7+vzi7fLG4xdhXzb4mPdfp
         n717pk6Sb5+xWnoMvtwukiVHToheoLXt/LP7VoKxS1DhVts5+O3UfTpT2HnTdsMqd6cd
         6WrWC5Johvug+BoqRO5Ng0NtEk6VGnMr2AJkWjUIeAvTlVMZcasGYickTZsmxLdBkNYb
         7Cl8UH/FHrEtbZ98LEN8vm/6elMR6HVYrT/b3Zzv71ksdhVywvvvLBqOTwcc67rY5xBk
         8WUA==
X-Forwarded-Encrypted: i=1; AL+hErHPYKsL0OXgt1G+A+77wKUhaHuI/ayRQQs+7fO9t0GhaEdnPwqgCLr/7AGgmuhodJklkSGla5yCqDAS3Ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUn0BpMqKxNvm5EZiBrSNsWOedWWIHDpfQKNPLOQ85IgdW/Iql
	f0L1gQjCqZDNcPO5n1bzhedQ+Q/Am5zyTOCNrJNSn5+tODH6dqNmQtkr
X-Gm-Gg: AZFdTZcPdUSKZ+cT0z7p78odqMcsEaUNyqySh9OPoSY6RuPP9QQpI04c3Yx5kuFFb/R
	y6ZFqHs69ShNY6rG57yN9BAcUBaKuWg5mFfTfvMaD+LGL/W/Yh2zcfcalLKr4cKPoZVwtFj5keK
	bDuiUL67+MsJCCTLTaFEP3T1McJVKameA39fvMsz7fcPHhAFGAzWKBbvIAR+eioCBlEKSQgV7gn
	7/PRES4if+XPn1AkJiY/QBDMeiTJY8uT2hZA3rkU8dMi5FTihtj90+nvimNKub0wmp1h/fdjpVT
	Qt4npVHmlZOKRzt8Etr/e8Z2VLOI8S+m+CsVy8NKnPHGaiLkl7farIilJvosJmm9MF8UGnbFbKr
	tKhsCtmObaD80vbPvIckPkGFU9ZZrb5q6vKrkDYHTvgB9bj23CRPRqA3Y91ur5kI3TVXG0qR+mr
	DCLEEFPZpGyz1ce10zvuAqHlILaLPWKxs5CRVhlDKfMHmAXOBuFMYvuutF3aL0HM+JZxNj2ECo7
	aHWxffJOe9NhkB6WoyXHVV1CQ0u7lYkRMZGGLMYrJv7VXWkRBcbqU3LyI937cC5JTTjhvl/Bnh2
	3By2wti28KNIyWwKttJw1Q3MS9dmXd8is0yB9y8qHlqkKy/vtCe6PEYoiw==
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr10862437b3.12.1796990908500;
        Fri, 11 Dec 2026 04:08:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebffd57sm9270707b3.38.2026.12.11.04.08.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:08:27 -0800 (PST)
Message-ID: <9c3f0b58-1c9d-48b4-8aca-59b80dad5196@gmail.com>
Date: Fri, 11 Dec 2026 07:08:26 -0500
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
To: Hannes Reinecke <hare@suse.de>, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 06:39, Hannes Reinecke wrote:
>> +    buf[0] = TLS_HANDSHAKE_KEYUPDATE;
>> +    buf[1] = 0;
>> +    buf[2] = 0;
>> +    buf[3] = 1;
>> +    buf[4] = request;
> memzero()?

All 5 bytes of the message are written here, and only these 5 bytes
are sent (the function returns HS_KU_MSG_SIZE). So no byte of the
buffer goes out uninitialized.

>> +    u8 next[HS_KU_MAX_SECRET];
>> +    int rc;
>> +
> memzero(next) before use?

The first HKDF call writes next[] before it is read, and the
function wipes it with memzero_explicit() before it returns. If the
first call fails, next[] is not read at all. I will add "= {}" in the
next version.

About max-len 48 on 3/4: the netlink policy is static, so it can only
give the upper bound (SHA-384). But you are right that the length
should follow the cipher: handshake_keyupdate_attach() accepts 32 or
48 bytes for any cipher today. v2 will check the length against the
negotiated cipher (48 only for AES-256-GCM, 32 for the others).

Thanks for the review.

Martin
