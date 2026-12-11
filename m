Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021739;
	b=h5SE1mr92sPEliiW4bVsrOnwbPFhu5gD2iLCRCjomlnAKyPI8BXr0rrIHRHoUbgZgfch
	 AceQkFpYh1ZroGki2FrR+WsRh8eaHoi3GrhRbBfzc8PnKI5vgYBy18TzOoAB5BM0xeqha
	 UgR0m79ymAUM+W7rOBz0Npr80tc9YKFGRJvacwJBMq7BwWklUFGCM4aWBf3+F9Nt110sF
	 0Uyn9hVWah/4O19WtU5nZOuvgKLY/2Hb5to+CyL2Eo9Ee00eAnndGZqndWHs8/rhXplS0
	 rxwH7mIgPrsrWYFNex5ObLMU+4NExp1G0dJx/8hN3Kj4CUGpCdo89I7DnjnkSFdJK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
	b=cIKP/83KBZMS8pjS40mGVhcukIZFICRBUoBwlDX4xBShbL3+z6k/TeiXDwXAQ3U4+VEi
	 8r8d8K9UrCtKUrgfw++FcWRD/rCtDCRuPr9iQ2TeMGsbToFOOjkR1T3H1CdX/JQnbEnrT
	 +c+6GgSADxoIgKJgBCpS1Xj7GKdTqo8u5GB7GJOLIJfEC74KqeBSdmKDZjt9+fq2ED/Uu
	 CQqe13XPGGEaWXuk/OLxaolaAXnnXXwmr2ZZ/KOXhTOVYshwdY8Fl2wW4txIx2lx/zpd2
	 bGWnN5CMkY61k8YOrhBPUo6G2WTMPowBTeapUxtT9MVuz/NevAFchZNCWZN70oKJOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h21T5Z0+;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48445606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h21T5Z0+
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so504577d50.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021738; x=1797626538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
        b=h21T5Z0+PRPDqWNKVk1gZujnKVBNdJ1CnS8Q9XfOgvpdNSTQ+Oxmmn2aGqAf83xyAB
         LWHdTFJxEgFQMGWBRYs4cdDVDLomK/bErOVaXKPrv82SJWWA9aLsFt1GD0H2yrWL7o8w
         mTyKg2DKm8YCfKVfEy+GBJujxLCH5CkcptibT0FA4YRJNbVrIOt4B4ReVMRty8iYZG5k
         M9kcbZDCUv0GA/znf6HHyIOUSifOQqW8H3ZQ56DjSSVUV7EzLtt8CCOxt18mVcXUJ6bc
         5yIrbC0eTW+fCR4NPIaC0bFZSUZ/xnfvm2YsBFPEmfMhMC1ZESapqLhjc87E5kZCNbaY
         8XCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021738; x=1797626538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
        b=GLTCy9N0RBwhJqT9+qmem/L3VMQlEMxfnlLqnkz1J82UH0e3K/WyDqxgRMknqbmzuN
         5fnBPz+2axfQNYm/LV9GeBZy3FCDA0d8q5VwAPF+9TY0gxKPPCkKJIWwcLEt3rDumtrS
         ag26z2S7Kd6hvYJ4I/ioVTPv8ks6jBEfXMUABNZ3Tgz53APjFjwInZv7yzywgi1QASB0
         4jvuXTgngjxgTSsAswx58AUWGcEznCOPk7S1Knig5We7ON0XfGPwzqiWjAeesnzZVZbT
         3KN6K8ZZktDKw9SBu6oNiXFDAzykUWPdiYR9NPlAtSlKbuoCWrAYwBt5lnTAJU6aeOjA
         j+DQ==
X-Forwarded-Encrypted: i=1; AL+hErH712VS91aj88WpTPV1kh5YB6BDixwt7Fm9D/5Hntpd3l28JDeAa03KL77/iqrzSMtpBYDaPjD7pNxyIUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEepkcrNV9aQiOeKtBbiztiAR4d02hWZbBKu9CqJFyqemkTOuju
	CAve9ErkSU2EuyiXvA8e8UlA44LK4V2hvnnC0RABGscmAU0QuGSNK6RE
X-Gm-Gg: AZFdTZf+2MF0qGOpaA7IgDRKBbEjbkS8n2h3gmi/KVxw7Ym0ugTTlwyNqfF3dBAY1sb
	VkR9YccoeTDFu/rgsR13DZHPlZm7M7ZbIfS59pMwL1aPv7yrHkAkwTZrHJbJ4gCHweWsy3QaSox
	vPOMCZqquuHy3hGeS8DSkg5JyTzs201RW3Txn+CmjRhLEuJ68jqjnz7UCgp3tN0fhQpZMVYeCEj
	N2oBugVsWpB7zaBv8W00jaT3/+tbmhBLUaCcrrp0dNLMQ2YSpjBTP7VaKNmbcTcqzHchlCUnZWE
	uhxsfSb+6od/4mBRjF7WOqfLGfzlYU2B+S66ycM5N6Kp39c7233+4SmavVFxWG78z1rcXPfhSVu
	3tl6OaEgt5GrzgN7n1AHk1sJMIngJIuDuyYqHW5J1VN0eDT0aJaa6D9T3nGU7IETbPN/rKQQobV
	wrrNazgp4zjMd7S7/21GtnLBMNBszDpcJ20my4cRMkIvGnBDJxX4wJKMkzKCn0SNsr/Y6JjFGcn
	ZnnS8/4qiyafiBlGdiZCWltoxJgq1B9n+hJ8iBdVVY4KvhbiMwP6ev1i156W2N4F1pbsl5hGC4E
	oC+7gRVWxI0Hx/d3o/78o8FoddYyEEb7gvDW
X-Received: by 2002:a05:690e:4188:b0:679:9bc3:5546 with SMTP id 956f58d0204a3-680500de16emr1962201d50.60.1797021738377;
        Fri, 11 Dec 2026 12:42:18 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b5d0f9sm1784020d50.17.2026.12.11.12.42.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:42:18 -0800 (PST)
Message-ID: <e4283e33-0470-4970-8dde-a6272857f8a9@gmail.com>
Date: Fri, 11 Dec 2026 15:42:17 -0500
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
Subject: Re: [PATCH RFC net-next 3/4] handshake: pass the traffic secrets in
 the DONE command
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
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
 Alistair Francis <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
 <sashiko-outbox-264377@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264377@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> Is attribute ID 4 intentionally skipped before tx-secret?

Yes. ID 4 is reserved for the session tag attribute of Chuck Lever's
series "tls session tags" (v4:
20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org).
v2 will say so in the commit message. Whichever series lands second
will be rebased on the other.

Martin
