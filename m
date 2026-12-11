Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021708;
	b=R8NJnwZUMrPmKywqwQSyanr1X6SSMfUxJusyfQiLks8ZXP+Zwitwmf+DbtlSVg8cNWWD
	 MjuwVvqiv9s03Ey2zcktK0q9IvaQoLkMwF9DOql9tbTKhA6YUJEBcVt+6XyHyT297Ohq0
	 mHPglwwER9dRTo+JeTdh2AEjmDS5MGmf5cj3iQ7X7I19N0ueuV65BYlLjtm3N8Hx0g5Tr
	 JOzjAV51YuRv4oNQr3biHlU6RcBnwYBWnM0owUCRwAnFzrHG7QNQ4JBRHJpmua0/QZYC5
	 2O2OP+aYlODDtgyRBcxjKYI4u8Bc+gQFFU+7l3IhTVLVgP2k8sidaiHc8rL5A1vLhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
	b=PvsJ1t5c73fXujmTcVBaqd7IJpdPQbcSsEGHWwzsRk80KSNACY1YwEYRGMGNEZZjI+//
	 rnZR3cq8UFnMkaUh6kh3SSlXQUvWscKnzBTKX5xfnbr0qPF+X/CsqlJB019e5zOAnZUbl
	 iiX8RLRvenPs1NDTZaunx6KDeCISf4uG0vUZK8QyMdMR+Xaf/pIvVZwafXi+eoB6rFZnk
	 zcVTG/ST25WbUBMgMOb62331nsln8OmUJ/RpovtIZjJI5a4RzWVzvqYoTFRc4JHn0VRF3
	 7w5Cdnte+n2UtumkMzB8t9Bo1aQmkTxIXZOuZMGmagY6LwfTG6nVK2uBtzL4eARMuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq1Ibuda;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8372606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8372606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq1Ibuda
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-67a1a96329cso382100d50.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021707; x=1797626507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
        b=Vq1IbudaJK+ER++XaRTkjRmwWIJeStmokIUCa3U5rK09IyAE6bHYWqnC4ffQ3WkmhP
         RdBjaTCm6I2nsVYfQcu0SftbIgQSKYzbTknQTxdvMGKEU86ZB3W0rV+jpelVAoEwysOP
         Dyrw4jFzxvtd+t3dFy6PpFfoktI71/MsgXV4Hgp0wBl428QQLqJMA+WXziCdIYI2E06p
         biWoIBUVyaj6af20bvqFvPr2E345MjsPPkkAbYCb7BRakLnFEo7GxN7Shfub9AOnuJUx
         D1bEbdFJck+GotaxBSrSXI27EJ9tiEuoWK4doKBCFw52tocleyyKUqeHHkcvbqaOzzl8
         nipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021707; x=1797626507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
        b=g2iHlM9W3MdoUzfP9Og4gmw0VvU/ryK4++24jyC4PY3jhCVsaZ3DZYDLSs4Fo0h/dG
         Waftu3nvP8WwKuv1tPwFK7vr+IUo2SJQii1wjba+Dklu9l0rYQB0pX/BhynJaj+MiF8/
         OKgopjCBpT+M83xGwOIfaydqUku61PPoa1w8xpnmjfVJzb35ZqELf1Im8z8xyPSR5aUP
         U27Oy6P6v7jIYFjzhntY3RoxePU5SkK26VkD3TTSZJQ4MZlkXAsilUOOXHEKdJZqzohs
         WCHjuMLq9CdXL5SaJ13FT8+MnYeWrmP5yko7iXGTQAo6I3y3iA2V+WGIMV6Uu4v5bapt
         ueEw==
X-Forwarded-Encrypted: i=1; AL+hErETcasqqod5slEJQz+c4hbm5wYAAo9QWd8Wrtmv0EuSnrzC7/ZPwI7BrjYclYthKePoPW9l6/U8FBdJp1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnzfaweMwihFN2RXKAg8K9Xvl5Kv8go7IPYcfLCZLSWiD0ge7N
	mD9E4QVhuPDNG/Q6uirW3yo7eTsmmaKtRG/AA/rjo8ejsUS/kPH3jBB6
X-Gm-Gg: AZFdTZfX09AMCkW1yl5hX6ldbhNFzICgbbE3moozIK7WEifNftxKCixF8aTWzjKdpJN
	xkmZAqyZxqdh5EcO7jxI966borccAsnxCu7lga+8mZBHSzIZcrE4Qk+StVxQtW9IMWS6F53f0x+
	Z8IIDOiLQnMtd3xJV/qyrkXs41dofPwjVLUIdZ7mF3tpLyh13KUy1CkaYNixcNbaf0aURRna3Rc
	NrNol6Asfy6mSKqa5GdCBAAm5Df9JKi/Usl7/l0je9kpfCAlmLku12ZIcVpEhWKRAH8YPvgitod
	BW3cnLbS7FIVwh5feI/1nh65+h3tMoKo3G/zlDeuNkfKh84yrjkHelVeO2QShpQ+8TGHs/o+Q+s
	aOUAUGFzyos/vBXKoMQ0a8vu27GiJ5GH/zM3HMUSQMYBKSZLUf5wDcTd8gZAhLsc4du19cr9TF5
	TQunesQSTKnogBsdQuraMbuRCao0zLCSd6j8ho0rmAbtjm8dsU5aOH6wQ20QM7HNA7A/sTuJHl6
	IsH3MuSwGtpXZvi+A8Tjj/DqaTtuAHDDdAcBicbgujUDxBCWJCkngDjVb/7RN99Z/VLbPswC/Jl
	MIfYZojyyDaWyf9qRUYnwRBY9AGgV4HS0C49
X-Received: by 2002:a05:690e:1698:b0:67d:9fef:d60c with SMTP id 956f58d0204a3-6804fffdb3cmr1737529d50.17.1797021706856;
        Fri, 11 Dec 2026 12:41:46 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680508248a2sm1783232d50.3.2026.12.11.12.41.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:41:46 -0800 (PST)
Message-ID: <68a1dc23-0866-4fa2-afa6-fe0b6880821d@gmail.com>
Date: Fri, 11 Dec 2026 15:41:45 -0500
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
Subject: Re: [PATCH RFC net-next 2/4] tls: let an in-kernel handler process
 post-handshake messages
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
 <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
 <sashiko-outbox-264376@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264376@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> - [High] tls: NULL deref in tls_hs_rekey() when setsockopt clears hs_ops
>   during TX wait

Correct. TLS_TX and TLS_RX take only lock_sock(), and
sk_stream_wait_memory() releases it while tx_lock is held. The race
needs a user space process that calls setsockopt(TLS_TX) on a socket
with an in-kernel handler. The kernel consumers keep their sockets in
the kernel, but the code must not depend on that. v2 will take
tx_lock for TLS_TX and TLS_RX, as TLS_TX_MAX_PAYLOAD_LEN already does.

> - [High] tls: consumed handshake records reset empty_run and bypass RX
>   burst limit

The handler consumes only KeyUpdate records, and it aborts the
connection after more than 8 KeyUpdates in one second. A peer can
therefore not keep the reader in the loop for long. v2 will still
count consumed records toward empty_run.

> - [Medium] tls: cold cacheline reads of hs_ops fields on every SW TX
>   data record

v2 will move the TX state into struct tls_sw_context_tx.

> - [Medium] tls: failed tls_rx_handshake() leaves strp msg_ready set
>   after rec_seq bump

This is the same as the existing error path after a failed decrypt.
The connection is aborted in both cases. Only the error code that the
next read returns changes. No change planned.

> - [Medium] tls: tls_tx_key_update() drops tx_hs_pending without abort on
>   tx_record error

The error is not lost: at the record limit, tx_record() returns
-EKEYEXPIRED again at the next record. v2 will call tls_err_abort()
on any error from tx_record(), so the error is reported once.

> - [Medium] tls: tls_tx_key_update() ignores fatal TX error after inner
>   sendmsg returns len

Correct. v2 will abort the connection unless the inner
tls_sw_sendmsg_locked() returns the full record length.

> - [Medium] tls: zero-length TLS 1.3 handshake records bypass
>   hs_ops->rx_record()

The full_len < 1 check is in mainline. Such a record reaches the
consumer as it does today. RFC 9846 section 5.1 does not allow
zero-length handshake fragments, so v2 will abort the connection when
a handler is attached.

> - [Low] tls: tls_ctx_free() invokes hs_ops->release() without socket
>   lock

Correct. v2 will release the handler in tls_sk_proto_cleanup(), under
the socket lock.

I checked these by reading the code, not by testing.

Martin
