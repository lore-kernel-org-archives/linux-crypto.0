Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001881;
	b=aDNpslRFygpYJAKTrK3KGZjFfWEHcSf6FQmOJ4D8OWWi8WnEUiUWDBROiQ2ZpoNaczQC
	 534RiW2Lsg0v649vJKOStOLsBiRJkuZIQ2Qpi4nFWEs6d2ZDysvfvEhWGBHmF76AoUKDH
	 kJYv74KiErsbpEntHja7epKlFRryfKn1YiPVE35HJjssyNN7Lvz1d3VqYWYL0x4edMMfy
	 UA6xn8EhO4MPu7LQ3oUnPwD+SsLdGbv2/+LkYguVh2WuQwNj2fVornaMhJd3c6GB8gPAD
	 ESCz4DfcUHCDwzt9Zzi3tO7oEDtWLbZ3yILm9K0ZMe8SluF1y8cIbpGiKFdVJeDUg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
	b=anqWbxbLEeIqt5UtZzh1tECNYVVAb1/rBvvvi0EOVF83d+e2uDFj4YVLgwjP/jEw9mGh
	 P8tc6Q2Jn1DYQYeWozL/AvSMKpQRDiUdy85Y4Qd35Bt2QvGn3xB07ZdevgbD+Tidjtenp
	 YqzEJ2KmcUEuzI7/nGdgMhqThaY9skvLa32WPjXBUBcjB7AMP55S6X2In3JsMaQd0mZxx
	 z3if+mCXuYJCM49f0DpwytA+bXAYTZAB42l36PaFFkaF/N7iEyYZkPqTGgcyDaeXS8BX7
	 6KX5bnqu5oBMLpBofOuDeMG6gbWjFoJsRrpTUm+A6fWA3aafqBZTK9iodlEWCSC1J/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOqfZyvc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3B7606A327
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 15:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOqfZyvc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so8419875e9.2
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 07:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001879; x=1797606679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=LOqfZyvckJ7Bw+qLdVjAG0YvlJ2vyjmoKE9nc3CM/hFq8Ex0d6i1U/BcVcJXKsnyJe
         rya4i73Ps31nAymwRWAa2DOru2XiC4q9oZt5bCXDJ3sKRTh+FIHG9jdYBHnHXe/D/f+l
         Z42Q5SZGwwq8idlM7BAYTnfukqQyf/+H3L/9jnHEeL3EwSxhqWvKrg0mULg9akRxNy3g
         VqmHgzN2M1yFv6GS5TGo+Ds8gDqoEMqHL2SYj4vzbuhoSdKlM0KKuYRH0PetqVJ4qGeK
         SETlk+UhOozbcP/FMNOF9KN/e6d7ZTGPAd3mujfkcLs4LlDyCL8QvqzvDGcu3zn5Bzkx
         eynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001879; x=1797606679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=Ny7oYlF6UwbTdJT85L4hjLaBy4SRXEg+YJ82BgMuqxlIq7ql1I8pGh7GTQiSWde57F
         FA+7yQAcTgST1dcDljuLqRnaM+xSLNTpXtFIlG/6cnPjZkqkKY2ivEc9NSk9SlRVavXA
         Ayf6E0hvTGkAa6IFVRQsi6CVk1mjngskX5DZyj+X3X5GoyMUIEpV4EYkb6OfDhp1jegB
         CATf/3l0LxD7Qu8WqPR5On4L45BxKkn6uxOPzdcE8VCGFxBjAUKZN5OYsU8aSIEMn6SP
         HFCM7VaUGtq92hVy9BxZsh8GGf1MKLb9DCO1AABSz3woWMnMeB4t4obb+U5ijV8bd/tJ
         FDow==
X-Forwarded-Encrypted: i=1; AL+hErFljOL/hp3WW3fytcs1ijLak9TBYoV1+3donxl+03lS2bXug/oVqYPKeCN7ljwNTwKj1KJ5hOC/C2ximtA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zGv+fVammjJHfPBFeUAe6b5hqbK9q3VcgmAan+xw2Lo0mUz8U
	JDWS3XDEVuDOp+ViA/dmFehLYirbxjsOw969IpaVG9dlqxXCbAfW/Ijp
X-Gm-Gg: AZFdTZchOjta55CkDJ4oc13EABN2tFLYFEV1TDLp3EgIQTMPcIh/M42tMHfAODX6kqT
	kL8SxOyqGQ0Tbt4rSvPcxBIkTTxUI/JFgXWvXPXyKz3KwDLs9ZomIO3EDNByTEMj2okUGHHQlty
	+Kb+zzwnFOwVd7FrcNqOG8ZDvQBQPVSFTdMo5cP818l2BkuSnXUXZrpvCZaPhk9juAUJUt0ay9P
	cx8dRpFuTyMpm4f9cFtV0DYm4BFbVB79pXMx22HsrFPhi9ZlhbKVhCL1Bs/eIgjWdZYbh1L3ReU
	olQROom1InGofrSfybfB7XQ7AsJbVMBSPAHworsHu0FgaWPBDe630/NcPzxqvEgB88E7SvmAJyB
	VpMH8u2BRKOaUDp14zfaV5Qf/9qa1BPu8+bRf5ZB+vc8rxwY8bpX7kOtFGNGvQLOpahqbn1vtAY
	/jZCjuFcBbNNZTuRa/d/FMoZQCGMdOlPwdK+rnErpOBMVMEr0cdqNceAbRE2flLk9GoDXdrlHol
	1/9ILr37KyGJfmKpjBS71MydphG0DfLgnBQJZqyB80X86czT/gGNkakbqj6wLZUk1YuoKTvmneF
	pbTb2DK6zk4rZGAK3ta+Dfy1pL+ThjNGFPMGPuRNOGARYM6A6as57SphXV+orieuiQ==
X-Received: by 2002:a05:600c:3144:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc27a30d95mr58495185e9.27.1797001878917;
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm55451255e9.0.2026.12.11.07.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:11:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Martin Belanger via B4 Relay
 <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: martin.nvme.dev@gmail.com, Sabrina Dubroca <sd@queasysnail.net>, John
 Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Donald
 Hunter <donald.hunter@gmail.com>, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Hannes Reinecke
 <hare@kernel.org>, Christoph =?UTF-8?B?QsO2aG13YWxkZXI=?=
 <christoph.boehmwalder@linbit.com>, Eric Biggers <ebiggers@kernel.org>,
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Alistair Francis
 <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
Message-ID: <20261211151111.4f0c9007@pumpkin>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
	<20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 14:11:28 -0500
Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:

> From: Martin Belanger <martin.belanger@dell.com>
> 
> The next patch lets the kernel install TLS 1.3 keys for KeyUpdate.
> Use one function for both, so that such a key takes the same path as
> a key set with the TLS_TX or TLS_RX socket option, including device
> offload.
> 
> No functional change.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>  net/tls/tls.h      |   3 ++
>  net/tls/tls_main.c | 117 +++++++++++++++++++++++++++++++----------------------
>  2 files changed, 71 insertions(+), 49 deletions(-)
> 
> diff --git a/net/tls/tls.h b/net/tls/tls.h
> index 60a37bdaaa25..1e7b2d1568ad 100644
> --- a/net/tls/tls.h
> +++ b/net/tls/tls.h
> @@ -147,6 +147,9 @@ void tls_strp_abort_strp(struct tls_strparser *strp, int err);
>  int init_prot_info(struct tls_prot_info *prot,
>  		   const struct tls_crypto_info *crypto_info,
>  		   const struct tls_cipher_desc *cipher_desc);
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update);

You've got two 0/1 arguments, one 'int' and the other 'bool'.
Being consistent would be nice.
OTOH lots of true/falue arguments get pretty hard to follow when reading the
code (of callers), named flags read better.

>  int tls_set_sw_offload(struct sock *sk, int tx,
>  		       struct tls_crypto_info *new_crypto_info);
>  void tls_update_rx_zc_capable(struct tls_context *tls_ctx);
> diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
> index d24e86e7f42d..71977a8f4860 100644
> --- a/net/tls/tls_main.c
> +++ b/net/tls/tls_main.c
> @@ -618,6 +618,71 @@ static int validate_crypto_info(const struct tls_crypto_info *crypto_info,
>  	return 0;
>  }
>  
> +/* Install the key in @crypto_info for one direction: offload it to the
> + * device if possible, in software otherwise. With @update, replace the
> + * current TLS 1.3 key, else @crypto_info is ctx->crypto_send or
> + * ctx->crypto_recv. Called with the socket locked.
> + */
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update)
> +{
> +	struct tls_context *ctx = tls_get_ctx(sk);
> +	int conf, rc;
> +
> +	if (tx) {
> +		rc = tls_set_device_offload(sk);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 1,
> +						update ? crypto_info : NULL);

This line isn't long enough to need splitting.
I also think you could kill the 'update' flag by making the caller pass
crypto_info == NULL (or have I misread the code?).

> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +	} else {
> +		rc = tls_set_device_offload_rx(sk, ctx);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 0,
> +						update ? crypto_info : NULL);
> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +		if (!update)
> +			tls_sw_strparser_arm(sk, ctx);
> +	}
> +
> +	if (tx)
> +		ctx->tx_conf = conf;
> +	else
> +		ctx->rx_conf = conf;

That code could go inside the other 'if'.
(The old code has an if (rc) goto ... between them.

David

> +	update_sk_prot(sk, ctx);
> +
> +	return 0;
> +}
> +
>  static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  				  unsigned int optlen, int tx)
>  {
> @@ -629,7 +694,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  	union tls_crypto_context tmp = {};
>  	bool update = false;
>  	int rc = 0;
> -	int conf;
>  
>  	/* TLS and sockmap are mutually exclusive. A socket already in a
>  	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
> @@ -707,55 +771,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  		goto err_crypto_info;
>  	}
>  
> -	if (tx) {
> -		rc = tls_set_device_offload(sk);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 1,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -	} else {
> -		rc = tls_set_device_offload_rx(sk, ctx);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 0,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -		if (!update)
> -			tls_sw_strparser_arm(sk, ctx);
> -	}
> +	rc = tls_install_crypto_info(sk, crypto_info, tx, update);
> +	if (rc)
> +		goto err_crypto_info;
>  
> -	if (tx)
> -		ctx->tx_conf = conf;
> -	else
> -		ctx->rx_conf = conf;
> -	update_sk_prot(sk, ctx);
>  
>  	if (update)
>  		return 0;
> 

