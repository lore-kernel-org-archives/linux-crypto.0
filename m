Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440333;
	b=cRcROmHaKgy5oSe1BStsV+CQuIC3v9bX2ewo149V+Z4F5t/XFiBdgmwqYX6HlS2ZH+Lw
	 mtho2YsXd8aPdtrxpezboO6CdfLWdhGamif/2tZOQZI5Misvb5sdvrFf+nMcjfiTEokI8
	 cH9TGUjZnX9FXfgl1nhr0kudY7BPaNWdUnionNTCzvjXqLOgRsyzm/Lu/4kZHAr997GrA
	 mUbTraMoVaLe62z+vTrSUvUYy1HSOwfkI85UionnoIkYLbnHgLOOsZB+Djb3N1UbJg6qt
	 6qRjCEzLg3SF0MDrzPvZnKEJFlpGY90liYJ2mYXh113Sq2rJt7DjqdOvyINUKMuhEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440333;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iYdvDRdHaLiMDtWZMUfi9TmmC/z4JSOD4NnXSbTz16Q=;
	b=XMLT35WdEZveivxVS3pK5B60+Jc2MkCXxXYfu478+mfjehso/q4AMhE/WI6ClTUk0pwi
	 J5gUCVstKIkYmdTrYv+HYhWJpUCjXgRPi4AxnrW1cOUELjK09W3kFxsYT9+CIPVGV2NfV
	 DrcHsSFhdkOpbtG8th5O2huVwTEeRrYNup9BO70yq391OSFnGj3A5TyxFoRoiyMM59VK6
	 xDsWmhutjzlKQJc/vUfJ01q3e2PnOwFmcw1oary5BK8nOLcLBNSJRTlgqtMfk/2IKoNKi
	 Z6voGu2R7D1BGW+PlpH07KC3MvpDxxVHIM2lK1aiihcSwwPheTv2193Vt+MT4xHqPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=eduA+zD0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yL7UJIy0;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F3C606A327
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 16:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F3C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=eduA+zD0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yL7UJIy0
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.phl.internal (Postfix) with ESMTP id 6A62313802B6
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:58:47 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 11:58:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797440327; x=
	1797447527; bh=iYdvDRdHaLiMDtWZMUfi9TmmC/z4JSOD4NnXSbTz16Q=; b=e
	duA+zD0GkzDk36DPzuzlia+0yXIhH5FG1wS8dSAR7GCPO3mKB0nowkEK5pHzHxa2
	7h++wwqd+O/IcuM3OvyAtZHRMDKM1i03Ov6RoqvcDB+zHxf/7U6uXvJ01Q83szSd
	96kIHZYeuIFdu1plk4Q4gzbgOg6t+xAtiWeNhLwUlZjlMQO0ML2pWOvfuJlnSJyY
	iuWUTu5XKkWSopT7lRdoEVrSfPT1H9A5qtofwNA+9P7K/8onZtFuaha9jyOVXctl
	Hx0G9HoG+3kjPFGodTQ0OzyEUvTUKeeEoax7yDKvEe/0b6ouKEPwT64LkY9/+gyJ
	j155ZtD7ueRfbVZjAmeIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797440327; x=1797447527; bh=iYdvDRdHaLiMDtWZMUfi9TmmC/z4JSOD4Nn
	XSbTz16Q=; b=yL7UJIy0cn3SJEIpebuIHBwNEL5TNa7xWG5prCDInBd56Y01jb0
	wHaIncmpB8QukjZGsyX1Xs66WU7DFRPg+zG2EZvo1Bxd4/sl9HsOQrcI96csS5T3
	P2McJVLQ8KYaykvx0O5DJIzBsyuoX5OEghKYrV9kDU54GHvc7/kqVH9ZhvN2pE2k
	60IT07ESoSEbl2cCPCeFbKkaSxBfYOTUMSGV1OAdm0RqeND+USxmB2QDShmjqmQq
	L+WY/KwyIOXPW4bVYNkm39duak4ZOq5Gwf4YZdd/mzNTxAzpXXQBjykQLxzxC1W4
	POV8k2thot9kAkqQhWXr/EtMS8am+JVca/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797440327; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:pXv4reCEVg/uOzQkiF7yYSFHLufcqTxwTBpnRi8XCh//SLL
	9O4iM8dZjpCGDAkSypVPKjYVnDX379HK6aIV1k8xJHWqd5oQZ7/KN1Jjf8w45prQ
	I2M+yilcR+fIMJRv1mL8aeYEizlR5OekRJsWH9/hj0zW2G7A8G9I3i2E522WSyUg
	N0wdcn+M+98ZcRXx6I/VOKpUK/QPk+qx/CI54ZCc6nOzYWIa6uUbHoCkuruSY7k2
	rgUNmJFILLYlktYe2UYkTFbrZGz29kucoxhZ+fmtPV3xDCClIfmgkatBxaQAQauK
	X7RbKvj3GokdbuGuO/5hcDcDSE/SYRAiArmW9ug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1P2eA4+Ot1oamGwANlnrUoD8b3f1m293/T3eQ2m1z6U=:TMTjj5O18WuOj+X4CdmXE5h+HbkkKaw647EpvO5jFVA=;
X-ME-Sender: <xms:RsMia0whsh3sDQqqXx6xmP-7tWS_d1vLsgXrAvNIN7sPLupCR8XOUA>
    <xme:RsMia5UsgzA4H7ndqhTHnLZAeaAhnqkGYXVdZVzZ5IsPmkJZjl46SscjFu2uu0VvJ
    5O3CDQrhLsgJuSnj7KSwkAoi3pM7r3xJzNHMGZoP_YkWZjjuSwjWmWQIg>
X-ME-Received: <xmr:RsMia5SuyweR2fORvPJQf0O_zLnFecys5omkc3LtTNOI02VY6F2wvpPvbp0>
X-ME-Proxy-Cause: dmFkZTGewZ3yq8A0auVyjEEFd6yoZun9lJh6jCCe2G5EZayoIVVvdw3hkW+I4tld6VUhhW
    tHRQMOiDxK0L4iQU3eKw7cvED1epv+iXtHA3rtLDy0R5j05CMoTTXmk+x+kI5FSOF7hibq
    XAi7YQY3P0fq+w7Ly4acwDeFSZCWuWhemHIj992y371KoE9yEyzVj0GdhuDXC0Sh2mnwYG
    tDdf4u8Bseu76fnU/3O25GrGIoA8UjXJu80iyzyOsuYcw1v57f8r4LKZevQrvNQe4F+oOx
    lzfEDsagp+TGdmbF79g+e8rQwC6k4mFnELr3MLYclC8KaY36JmTFzyf+qsHpZ4ZJjqVPcr
    WFQj8mzCpReL8bR3GbNRYfnsV4QKGQPjakOniiSkchrEKWtnZd236c4Udxbr/T8gyAvXUs
    fG5RDFv7rOjLCgjRcgkYn0hTP1FTgzhFaWCe8wpL3mKz6stATD/a51P3YapzhNJTEauHbm
    76Hfge23QLEfJF++Lf7pr0oT6soBqBdogaDmC945t0KpWR/ZU4ZVknsCuoQiQ0umbcix7J
    wV6qHvVJZj6qkvvURRZ8NeuREFbzwVJJhc/rlt9farSPxUpd/nAm44686IZKD4RY+EwRmD
    1FOdjXm42PQ7RngCik9jZ8mdQEiPB/a9O3opMVgE2+RuoYJNcBTdJS+sZmyg
X-ME-Proxy: <xmx:RsMiawOT3OuJi1MrWsTv-eBfHy0P_M9CX1HZ3_lVgKzK-WZG4fBRkA>
    <xmx:RsMia-wFFNiHnDBbJaJ86EjNeyPTJMCTtCJs5JaBVK9M6zY91GPxLg>
    <xmx:RsMiayomrYWcAyzoXOSzu8ojUpQALs4_vssRkUcGnBLH8lvJr9hiJg>
    <xmx:RsMiayhUf0D3MDxPYqDbfDSf2TjB4eY-n8ZwJzAFXVNuG-1Ag68G1A>
    <xmx:R8MiawMwpPB8RCLsML7poK_dQhXTsfac9-cFLndhbZ03pnKZoexG9D19>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:58:45 -0500 (EST)
Date: Wed, 16 Dec 2026 17:58:43 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: martin.nvme.dev@gmail.com
Cc: John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>, Chuck Lever <cel@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	=?utf-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Eric Biggers <ebiggers@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
	kernel-tls-handshake@lists.linux.dev,
	linux-nvme@lists.infradead.org, drbd-dev@lists.linbit.com,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH RFC net-next 0/4] tls, handshake: TLS 1.3 KeyUpdate for
 kernel TLS consumers
Message-ID: <ayLDQy1TI9W8IYS3@krikkit>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>

(I'll ignore RFCv2 for since I finally had time today to dig into this
and I was writing this here, sorry. Anyway, I don't think at this time
it makes sense to address sashiko's findings.)

2026-12-10, 14:11:27 -0500, Martin Belanger via B4 Relay wrote:
> kTLS does not handle TLS 1.3 KeyUpdate.

kind of a nit but it bothers me: kTLS handles just the right amount of
KeyUpdate for its current model. It doesn't do in-kernel rekey
triggered by the KeyUpdate.

> - net/handshake keeps the secrets, parses and builds KeyUpdate
>   messages, and derives the next keys with HKDF-Expand-Label.
> - kTLS provides record-layer hooks (struct tls_handshake_ops).
>   net/handshake registers them on the consumer's socket with
>   tls_set_handshake_ops(). kTLS then hands received handshake records
>   to the handler, sends the handler's KeyUpdate before the next data
>   record, and installs the next key. Without a registered handler,

This new approach is still entirely ktls-driven. The only bits that
got moved to net/handshake are the UAPI, HKDF, and some (pretty
trivial) parsing/assembling of the 5-byte record.

>   kTLS works as today: the new code costs one test per new TX record
>   and one per received handshake record.
> 
> Why some code stays in net/tls
> ==============================
> 
> The KeyUpdate must go out between two records, before the next data
> record, and the key must change right after it. That needs tx_lock,
> the socket lock and static kTLS functions (tls_sw_sendmsg_locked(),
> tls_encrypt_async_wait()). net/handshake is built in,

But... why?

> and TLS can be a module.

Even if net/handshake really can't be a module, there are known ways
to handle this kind of situation.

I guess that's the only reason you need to keep that much stuff in
net/tls? The ping-pong between net/handshake and net/tls in this
version is kind of worse than the previous proposal... it's almost as
invasive for net/tls, and it's more convoluted with the indirect calls
and interaction between 2 components.

I'd really like to see something where ktls only calls the rx_record
op from tls_check_pending_rekey() (which would either abort, ignore,
or fully handle the RX rekey), and the tx_record op from
sendmsg_locked if the threshold has been reached (and that would also
fully handle the rekey, send a KeyUpdate and install the new key
together).


> Device offload
> ==============
> 
> Patch 1 moves the key install out of do_tls_setsockopt_conf(). A key
> from an in-kernel KeyUpdate then takes the same path as a key update
> set with TLS_TX or TLS_RX. When TLS 1.3 device offload with rekey [3]
> lands, it covers both.

Since you hook into tls_sw_sendmsg via _locked, tls_device_sendmsg
will also need to get that type of modification.

[...]
> So kTLS keeps the code that sends the record and installs the
> key, and asks the handler only what to send and which key to use. kTLS
> checks the record limit inline, without a call per record.

Uh? There's one tls_tx_maybe_update_key() per iteration of
tls_sw_sendmsg_locked()'s loop.

[...]
> 2. Only the first message of a received handshake record is checked.
>    A KeyUpdate that follows another handshake message in the same
>    record is not detected. The next record from the peer then fails
>    to decrypt, kTLS sets a socket error (EBADMSG), and the consumer
>    ends the connection. NVMe/TCP then reconnects with a new
>    handshake, as it does today for any KeyUpdate. With this series,
>    kTLS sends a KeyUpdate in a record of its own. The only other
>    message a peer normally sends after the handshake is a
>    NewSessionTicket, right after the handshake, long before a
>    KeyUpdate is due. Mainline kTLS has the same limit in
>    tls_check_pending_rekey(). Walking the message headers to the last
>    message would remove it. I left this out of the RFC.

Yeah, I think that's ok. This seems like the kind of "bugfix" we're
being flooded with, and that has basically 0 real-life impact but "omg
LLM found this problem fix ASAP".

-- 
Sabrina
