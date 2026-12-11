Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021868;
	b=oAszuhtEpy036hlRqiPZzcbeMbJRY+AnP+caxNmdkd/ebMq567o2qxcwTq8qY5w599NZ
	 X+h2dBfE9pRCgjhdbGMU1WWWnOmLDK3Dy7WxmUnN+jcns6bN1YuQp/s2karyFZuXK3U9P
	 dUr6x+Crr3jVsdLd0DA9MAMw+MPDqoWP+VC7+QACamIeYMvy0Ix97LdmWvc+MrF7MJSOX
	 1L2qF1hI7KhRfxhno83NRz27S5E5Plzo+xrNMsH/LlOCuqtHBABpCmnEgyvqBnTdo+HtK
	 /smVhcbfb782/StsfJy838B3TrnPCOAnjetL343rqZTOhN1KD+57M+lyWR5Ex8v6avQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
	b=KKyY+6Cspywu89hGNv7O1td0CeUM7QJITQQKkl3lKp+z3e+jem6EI0umDvQ6wWKmO10V
	 JeJUCgqFctbdewCngPBnxyqIY86Rgk2jFGba1cgFCpyZMul+pPb9chw6iWDWC3Lbncz5L
	 fLUTL0MvN3z+kOSlTQaW1ugY1g16BuvZI7q8wgDpuBgq2peruJj9q8WzXgcOXrc2QTHUF
	 diShKdGkg+tYF35866PPyek8OpmB9wkLgkf1LFqM/tvd537Q3PPkze1Eks+KkF7J2bhcW
	 Pe6fGEpDhKQGydgcRwuHifrMC18hjhzP/aZLrmbioTSJwdZRqZnLMjEwEZsC4Oi8Gow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9HjP1+Z;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C058606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C058606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9HjP1+Z
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b595602a4dso1837237b3.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021867; x=1797626667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
        b=c9HjP1+ZoUOZ7rGSDqzPniHCCT9fLzZmSRHtlMauq6Xxb588JNzrDJwmg9voMYGvvu
         hrmxxLZR/4zqQXuajNjcrDHBLJeLDOVojZJUJO8yPTqe2nLcoTXjWsS/syV6WLjlBoze
         rIRaFRIcSlll5hdoTkcWxT7Fh05bE5qJmzCNsLYYTvmOctb0/gsu9r7a/OMb7BxNYGbU
         XTWKjx93mEpguQT6vA0tDIQGg7KobDILNvvKZIZZbtnpLhDfMUARr2lp1aiuB6g7CwKo
         VMJaLpI/Ra2W9iEeR7ugXyQ3Ax1O5ggMdbWk6AHwyzM3FOxS/SX29WUHNMX/2W547dpL
         ophg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021867; x=1797626667;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
        b=obszxkFfhMiDyUj2K7MbA9iwblst9NcMBNkWEb7u6mUUGMIiJngz7E329k6vC7wAkI
         AueSn8u00Xf4Hx0wBR7ZUHW2cOF/oFi6diGLryEVQPZkgmqQCFyRTyv0sGq4AJC/3+8P
         AX4dNWJVXjj22UZcA6U/B6+P9j7OQvCFh3A6YqQGfmPfUZVjbpZxrBWEv6Vo4c9lcvtW
         xXwYmrVT10fHVHkKInMwekTGntAGOWrleN9zpdnzwFyjaNsjNFA6Xz3wL6lmGxSCV1sS
         SjlkvuAD0zhGN7mdr482rklErz1eqYdl8DLi/CLMalJfvrteXsLEPuswq+TBujSBuBmP
         sKNg==
X-Forwarded-Encrypted: i=1; AL+hErGVEatqgjlgYZpl69Bn6vByQqWs5RvPusmdw13xFVeSG3vJoRwspfRHf3sJDo7M1R32eOBEvinMhdAP5HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF36TROOdrm37tLi8CyfUFuggAI4Fb0VDQto2pZGu9QdivTay/0
	e4QbS+P2F8lA2mvqGiyIWc3rEo0IxE/we97mwdEtf0aL5BqGEN6/xl39
X-Gm-Gg: AZFdTZf7AZItf04qOiKbLOvHO1vhvfi6yc/z+WUMB5viJzdHtDAmC5wvDaodOkdoUVT
	iWXcWXSQSNT7/BCfunoVutbAgJgrEBfOHIdHKgFfzM16h7rmObpkUrkpxiqvZ28/b2Ql43Vbtl+
	DPzCuD44s4TJlaJRsx+E89C8Ic4DR5NKIkVBg+Ifwfi1FI/O3oCKLS+N86VnjkKwD+z9IKe4PN7
	6bsurUF85uwkccgZ9iIpJtjW5Ml4UJiCNMFGbTEmrHv69EKpLbrI9+ffJVVzxIbxNaDaTbCOHOp
	XHR4IitWMPbzUefFuAf/NzfDPeIGtv9MUL14Gao6t39xaxRshSoN6vy59OqdrGFQb/xbH7oqq6t
	plAjl8BoB2fMA3NXGLTc7TLk/XIx9Vk3QDaC9zGm6JaywyaINBmJnnE1j/VoDKBXtWitmU8pARc
	R7CEe/Ry+ebW0oLZ015wSjckfSGSBBFX6vCxdwDDq5QxYr+J1jIy208Rs9xZBxcB7hm2Rmxc9Nx
	ZiCkay3S9UpQjgCiP7ps5Kr0RZNdcgcTv4MVnWAsamEY1t0qsu1fh+8AtmS0EODtSJgb/y+pjLX
	plQWWxLTzYxuX9koGAhcSkgtk8maKKWxJxU3
X-Received: by 2002:a05:690c:e247:10b0:8b4:b5e4:e76d with SMTP id 00721157ae682-8b75ead3b7bmr10628077b3.59.1797021867149;
        Fri, 11 Dec 2026 12:44:27 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec21196sm15169697b3.45.2026.12.11.12.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:44:26 -0800 (PST)
Message-ID: <3b08af07-2191-423e-8cb4-b5801b49c16d@gmail.com>
Date: Fri, 11 Dec 2026 15:44:25 -0500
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
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <sashiko-outbox-264378@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264378@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> - [Medium] handshake: validate cipher_type, secret length, and CCM limit
>   on KeyUpdate

Correct. v2 will check the secret length against the negotiated cipher
in handshake_keyupdate_attach() (already promised to Hannes), and
return -EOPNOTSUPP for SM4 and unknown ciphers.

For AES-CCM: RFC 8446 and RFC 9846 give no limit. RFC 9147 (DTLS 1.3)
section 4.5.3 and Appendix B.1 derive 2^23 records for
AEAD_AES_128_CCM for the same confidentiality target as TLS 1.3. The
analysis applies to TLS too, so v2 will use 2^23 for AES-CCM-128.

> - [Medium] handshake: fix 32-bit jiffies wraparound in hs_ku_rx_record()
>   rate limiter

Correct. KeyUpdates can be weeks apart on a slow connection. v2 will
use get_jiffies_64() and time_after64().

> - [Medium] net/tls: NULL deref in tls_hs_rekey() when setsockopt clears
>   ctx->hs_ops

Same race as in 2/4. v2 will fix it there.

> - [Low] handshake: document built-in keyupdate module parameters in
>   kernel-parameters

The parameters are an open point of the cover letter. If they stay,
v2 will document them in kernel-parameters.txt and make
keyupdate_request depend on CONFIG_DEBUG_KERNEL.

> - [Low] handshake: fix premature ku->asked update and RX race in
>   hs_ku_tx_record()

Correct. This affects only the test parameter keyupdate_request: the
peer then sends one extra KeyUpdate. v2 will set ku->asked in
hs_ku_next_key(), after the record is sent.

> - [Low] net/handshake: traffic secrets in DONE netlink skb not zeroized
>   before free

Correct. v2 will clear both attributes in handshake_nl_done_doit(), on
all paths.

I checked these by reading the code, not by testing.

Martin
