Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602574;
	b=GQbyeXQekJ2dDAEH+SIuNXayLurEbs/+WfibWqTTGHEMAfIVoKBkEG+bdaw0Mdl/OSpn
	 bCoRPLropvmAi4FAPpLBMduD6PanFI4DQ74rQy+sFhRI6xysTZj4wVq7H46jyHt8cwG2r
	 JTLvZfZAgeA0OHvFUB1J8G1rsFj+ZZ+oyfwFOnScAmaNZEJ2dI0HUIHaMVGkTvyP4bpcm
	 L8cx/VeK+Iw5NUM6A2BOAZ+KD/9eYeGWxo3oENkT2854J1c6t+el6/GpD1vWhk90wndQE
	 kpr9oIgePm3Pgpmjj47vbkbA0R0DmrwRNH9Pb6K4HNuTFyHVhzkfoU0s1gwBaFKAzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
	b=RXcdGUhvxV4sOsYyEX4pB4OdY46KzSx2ugSnwHyUa3RYwKObIv0KX1C/9dHI/AlxAYfJ
	 sNb/+fThx5xJ1embVfZTiw9e0VqlfK1jgTbELkaOL8SqRGo+vyPPUFhJyxIAMJ5+h9RYO
	 EsOIGtyfrct5+5xn2+glAQlumjH2n4cYPAHOzVRxbuFyTmJyFECroaHbgTL/iJaJH1Djn
	 W/u4Kt94y92Wve7bZE5o206MzQ1I0TCWD550MVYtYQKv7Ho1f4xpBppgZdWks0FUAAA4c
	 8reEwStEVCmIUTLAUoCMtlr8uu/EdZcDnJvP81hX4W07K9akTX7uGwQzIjpBynfE3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URsVGviX;
	arc=none smtp.remote-ip=209.85.128.194
Received: from mail-yw1-f194.google.com (mail-yw1-f194.google.com [209.85.128.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0467F606A32D
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 14:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0467F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URsVGviX
Received: by mail-yw1-f194.google.com with SMTP id 00721157ae682-8b7bf894fecso5872417b3.0
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 06:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602573; x=1798207373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
        b=URsVGviXrfMELV9ag1xisvVjmwdiL9raAPh4BlW3dS+iwl7ToNBEbwmJHLsI2Kmiih
         x3tJxYyxqkYbeJGP5e47I/1xKUAqx6CQpmmwN7vRBf4uSvUBKKraoXL+wbJy3pfCk23Y
         dOWtEiZtEn2n0XCNaaizubLnKDvjYAkkQHXO7gQJEq9lgNBY/Hr5xaZ3jtqbPRK7fSTT
         EBLP69YnIwt8ZD/JC4gCcDCQSGpYJ7Uj6fnd0YCnPssKvGPEWZZmETBOy4+e5tjgiLEr
         flpsIOUpsq3Wz2m2ocb6uGC7KsFR4lK8cOi6mpqS5sW6maC4sGUtUS+/gDejfg9t8tlV
         9B4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602573; x=1798207373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
        b=rH8R3aaTEofBcOyboyAQccNF37G/a7cFehLwsZcuw3pRMlWi2gB9u1JK5JhzhetfKE
         qYWH1l+CLNNPVWqzM5Z6FilzkAx1vjD0S7jGQTbarui+ninTSzrKIRrA0o6TqYeK5+Bo
         KPTyI5SR4wPszfkTa4Mb//Cqz3jor6AyVXZ/RqP2Fj0H3mxe+PO7Zcgl6oGV4o265VTB
         wweKfAHu+21tbsdXrtJLZDvDJ9PK+9hy+kMSxAcn+UFagnuxOZQZpcpGVpnJp16wU3K8
         f/Q1p1yAG+jWhXK0s4rYhWfMG/jY7uW9jRlRMHwpVzcsXcah+obyUB0vD2eXKfLb+BrI
         Mlzg==
X-Forwarded-Encrypted: i=1; AL+hErHuYhzRYZpjgKDwgE8v3Lc52JrKRhtKQdzlsqM8M8Y9xG12hz6WW48WISEQibtkJN//77TQJx1y6EmNQ4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgSyskznBhOmOv3ugNVSkUFbiCCU44K/hmF0A9eNFf9xfvCP4s
	3ctYfMV8gwsfKN6jPsA7YuDIljXQi0Iqag5e0jReiFkraMbZ3TNQHrSP
X-Gm-Gg: AZFdTZduwe5zxESvPBFqdIT8UE+ZFUTrvvlwpffMbEzjwnio8AtDWMv1YM/ZqQVU12H
	Wzb6mJiSetyv9ynHFFpDQGGb+0FAGfhpBhYP+J8gGnV6xrQup1ypCPxjAVWB6LWr+z3HGEmWux8
	Kn5vwN681qvlg6yxlB66fVOAtDa5TKImRPjuVnHgaItFAYWYM6dcPwMTkJFQujMMTKG89RAug3K
	QeybKao4GBzxy8vgDp9yRLoRM44eqvjCbrNbOKvsmDWKifaH7VOM+vfAdfmlfNN3St8qmwC/oCu
	guWzjpicPcBERlOFvRKOv8Lp85hEl+gIA0wCHPKBlr7LMMMXlU9KMjIi4YtIo5hAauXWEI7pDwF
	3xEtlkv+sW53Y2HAyxoE03utWn32nYRzcNcXWqFi8vTWVLnRUooSqvR3hzFy1icosv5lDVl5Ohh
	4ycMzsjLWrbAEwG2WURFSCYqfJxmc9ecFggMFqTdTWSmOnwMOeDJ52pGKvij4YYpgzHEYuvyqm2
	LqRTvaQFu+8/eR3SewqiqpBv5OhmAnlixE9tNbLRxdbtvhzwAhEd/ovXDjg1uUkBykcSVoLAAuK
	L9TmlW72z6A/fVvJ1znSo2poBdJcb19gE1cvwAYUhM4WjWPnpdQUS+xq10hwsba8LF7Gr19bw3v
	0Yw==
X-Received: by 2002:a05:690c:450e:b0:8b3:4dd:5fb5 with SMTP id 00721157ae682-8b7ce8a7ee4mr29753857b3.27.1797602573045;
        Fri, 18 Dec 2026 06:02:53 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm54077957b3.3.2026.12.18.06.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:02:52 -0800 (PST)
Message-ID: <cfdf6de1-55f5-4980-892c-c37529826628@gmail.com>
Date: Fri, 18 Dec 2026 09:02:51 -0500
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
Subject: Re: [PATCH RFC net-next v3 2/4] tls: let an in-kernel handler perform
 KeyUpdate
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
 Alistair Francis <alistair.francis@wdc.com>,
 David Laight <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-2-e45efc101fde@gmail.com>
 <sashiko-outbox-277784@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277784@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Should the kernel-doc for send_key_update() and struct
> tls_handshake_ops note that send_key_update() can sleep and
> temporarily drop the socket lock?

Yes. hs_ku_tx_record() already handles it: it clears ku->reply before
the send, so a request that rx_record() takes in the meantime is kept.
v4 will say in the kernel-doc that send_key_update() can sleep and
release the socket lock.

> Does placing handshake at the cache-cold tail of struct tls_context
> pull cold cache lines on every SW kTLS transmit?

I measured no slowdown against net-next (9 rounds, all differences
about 1% or less). I will check if the ops pointer fits in the
read-mostly cache line for v4.

> Can a concurrent getsockopt(SO_ERROR) clear sk->sk_err between the
> two loads in the ternary, causing ret to become 0?

Yes. v4 will read sk->sk_err once with READ_ONCE().

> Can sk_stream_error() in tls_sw_sendmsg_locked() clear sk->sk_err
> and hide KeyUpdate send failures?

sk_stream_error() clears sk_err on -EPIPE for every kTLS sendmsg()
today, so this is not specific to the KeyUpdate. In the case
described, tls_tx_records() has already called tls_err_abort(), so the
connection is broken whatever key is installed. I will not change
this.

> When rx_record() returns a negative error, does leaving
> ctx->strp.msg_ready set cause the next read to re-decrypt the
> already-processed record?

The connection is already aborted at that point, and the next read
fails too. But the error code changes to EBADMSG and the decrypt error
counter goes up. v4 will finish the record on this error path.

> Can a remote peer bypass the 128-record ctx->empty_run burst limit
> by interleaving KeyUpdate records with empty data records?

Yes. v2 counted consumed handshake records toward empty_run, and v3
lost this. v4 will count them again.
