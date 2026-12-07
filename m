Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674104;
	b=Tf9WfYwxkUXlqEyzzrrfBOJO+X8FN4gsV9IJvuqp0Yq/jjPyakJzuS2NwXKMtmvftHqO
	 BxhFjPVM8F42lC4tN7OE9Y0nRk3oMsw+EBO/6YqX5llUfegyPeVIQP6VyA4Wa0HIJTKZd
	 n0mQCAE+YaUNpacs0La1dilADh2MuL1VA1+dZejWVWIIhtymSqCDtiAF4Oha+SBCT0ECk
	 Q2vIXfAwgqH3JM/JX2sngkMzBbxezgFfmjZalnljyE2i4vL2uFqzzlI2Rkkg3Hucka47v
	 kdAWHdfokFKDl0o6HC2Kj/Z1EZrOUPoita1tmgU1w8UC5dS4EuL9mMuDVFfxtTapqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tzLJ2biyJ0x3b6IC1yaP03eRNrrvwOmyRqQrdls3dbg=;
	b=pCDp7g+48SKHGamwavFhZrojt/6WhLGb3XwuwwRDanPUZzuCruIxMYcmZzVWP/Le4+9d
	 +unNn6AHNM9H8fUun2R//7GSMltu4oHXEvleo695jHoqYbTeIyKTXRSWJhciJg/uZZV3m
	 ywcbn1uoLpXn0lteN3dt/gNtHd7puyVM/FqaIIDgJa58qmyNbtD+Ifp8CZBuf5OC3XccC
	 TFC7f4PEiDztduMiVooTDlutuO7svaYjXk4/MXjCGuZ8GJ8s9Qc/W/Gk3PilCvGVITswo
	 IG9h7v91imICG1yFlMAR4aav416okO5QQ+ya7nsQaHpEJvzdyjEZC7oJ9mb5NlWb8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG5WO+tH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15872606A31C;
	Mon,  7 Dec 2026 20:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG5WO+tH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58D61F0093B;
	Mon,  7 Dec 2026 20:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674103;
	bh=tzLJ2biyJ0x3b6IC1yaP03eRNrrvwOmyRqQrdls3dbg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dG5WO+tHRzYSbt/Mw3PMdU5c5wAMYSuc3fNU6tjXbG3Px6nQ0G5XqqIZ/Cn38uNAr
	 fuznXRcq1G6GxlvwZ2s5DpMuyrR1IW51RxJYyuHHroOtwteC+cB34VrK1CKMfjpUiT
	 6qXNiXebhfqZL4LSDuapfP2pKWpvqZ05NJgCGgyuY7G9wLD8mlKg20/NyfYH0iXntO
	 jaSl/2uqBJDoQ/YzR9WdxGSC/UReqfYS1XiLgc4aWpqsreRIDXlZ2DeIJMdUAFcClw
	 DPhCy8djhnt6R2NgBUqiyHdh96/W7WFF6L6+ivQM8L8S5Gk8bOebbLO2dTHdoOqZ0I
	 vH30pazep2eHQ==
Date: Mon, 7 Dec 2026 20:08:22 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Cc: herbert@gondor.apana.org.au, davem@davemloft.net,
	linux-crypto@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: cryptd - fix cryptd_aead_queued() return value
Message-ID: <20261207200822.GC1010416@google.com>
References: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>

On Mon, Dec 07, 2026 at 12:25:40PM +0530, Mohamad Raizudeen wrote:
> cryptd_aead_queued() subtracts 1 from the refcount to account for the
> caller's reference. If the refcount is zero, this causes an underflow
> and the function incorrectly returns true.
> 
> Fix this by removing subtraction and checking whether the refcount is
> greater than 1. This make sure the function returns the correct result,
> even when the refcount is zero.
> 
> Fixes: 81760ea6a95a ("crypto: cryptd - Add helpers to check whether a tfm is queued")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
> ---
>  crypto/cryptd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/crypto/cryptd.c b/crypto/cryptd.c
> index d8dbf07ab426..fe03376916ac 100644
> --- a/crypto/cryptd.c
> +++ b/crypto/cryptd.c
> @@ -974,7 +974,7 @@ bool cryptd_aead_queued(struct cryptd_aead *tfm)
>  {
>  	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
>  
> -	return refcount_read(&ctx->refcnt) - 1;
> +	return refcount_read(&ctx->refcnt) > 1;
>  }
>  EXPORT_SYMBOL_GPL(cryptd_aead_queued);

This is no longer used and is being deleted:
https://lore.kernel.org/linux-crypto/20261203080333.145409-3-ebiggers@kernel.org/

Also as pointed out by Sashiko, even if this were still used, this
didn't really fix anything.

- Eric
