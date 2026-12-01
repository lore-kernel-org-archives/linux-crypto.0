Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139751;
	b=Tsn7cfT47mBi9BYElWkwbmhrEbKrDWDm6CDgEeNhyjjpxUKFhc4JIn+zotUeAxHZOnR6
	 0Cti8NDWJ0XjazDkRUiuUrjA/gTcr5XpNRsudHCwnYLGacQI++ZqhHTKBnVORorKvsj5E
	 V4qnZyZiWVMs2bN4Qd16w1tbfe4fPcjcg8jdogWRh1FaWxk+kr1/aZ76SPvGwi+J2AnyV
	 gPrQrkBXrzuAz39MVwyPkh0s8L5xXlxrdBYraunSdknltBnmFFUXB0kGWWP/Gszvr08w7
	 B3MSEcu1NUq79WSQ6kzEEyyCrZSxAQc6BEu2ygmgJqAQNDZymLux3QnOWfDdFNkZ5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139751;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IkeAKIw5tvB3ZxXqc3nDRkJ5clfNKQxP2/p34V99Z8Y=;
	b=i7k+eWKt5eu+w4dpu/Fgb0q/LMeS6i8tmjKlmQLrlcONKgwHb8BGq3ztOKKPaaOO6a/b
	 8/4RnBPEkjRyOZcq/9Q1xaDzekIUNuzIH99G3VYpsn9JJH9ODGcHumZEjB8+LjvQCCXkM
	 R+gp9PEMJCZti/4jBp24iAIq+Po5plbFtelG49bepXRELEvP7JvB0mTthD00xGypQF76E
	 54h2Ege+1nD8wzwgp7SAlQ8LeoYe3CfykKRyZJib4KjtcIJKOrOs7iKaO2Ng3bN5dnKtZ
	 Z2VJ+dVudbTXVBynAI8+khLAWwIM9wNq4laPNCAJWwL0v263iIiwDMEzAeB/Jjlk8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i55UXpHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B168B606A320;
	Tue,  1 Dec 2026 15:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i55UXpHd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BB6231F00893;
	Tue,  1 Dec 2026 15:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139751;
	bh=IkeAKIw5tvB3ZxXqc3nDRkJ5clfNKQxP2/p34V99Z8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i55UXpHdFjs6IlU8GB3jMs4dGLBCzAdKjj3JWKOuBYlxtsgybr/pffItIC1HYMw6f
	 wo4NvqqAfFwAuGD+7z47Dpjbon3Yv98CBikRs6pauawkXKBwHF05LoK8XWExmpMsFE
	 vTbmbZeseW4VdCuL9bu1s2u/jNdtuFNVgF4zh3y2gp3B2tR9comgNPpS5Pw9SZbgvc
	 NuqTrVCgvsxXbkf0gKRMoQYgAPj/Aiwa/94YiuNLdCk2+uYQsEzcpbq72ronbTWzNX
	 YuCkW74ZQvdbG7q2amlIkFB0ilDLh0Qsg6qeT207RT5HcwAcit0I7gZ/wUS0uTM4Nt
	 1s6vhhtI3sosQ==
Date: Tue, 1 Dec 2026 17:42:27 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/5] pkcs7: Don't trust a blacklisted certificate
Message-ID: <aw7q46YRjkhm9KAH@kernel.org>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
 <20261201-pkcs7-v1-1-ace9edcd1a53@pereq.eu>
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
In-Reply-To: <20261201-pkcs7-v1-1-ace9edcd1a53@pereq.eu>

On Tue, Dec 01, 2026 at 11:22:27AM +0300, Dan Carpenter wrote:
> If you have a signed module but the signature is blacklisted then it
> shouldn't load unless you have a second valid signature.  The bug
> here is that an attacker can load the module by adding a SignerInfo
> that names a certificate which isn't in the message, with random bytes
> as the signature.
> 
> The problem is that pkcs7_verify() checks for the blacklist but it
> relies on pkcs7_validate_trust() to check if the nonsense signature
> is valid.  But pkcs7_validate_trust() says that the blacklisted signature
> is in the accepted list and accepts it.
> 
> Make pkcs7_validate_trust_one() reject a blacklisted SignerInfo.
> 
> Fixes: 03bb79315ddc ("PKCS#7: Handle blacklisted certificates")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  crypto/asymmetric_keys/pkcs7_trust.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
> index 9a87c34ed173..7f8b80c8488a 100644
> --- a/crypto/asymmetric_keys/pkcs7_trust.c
> +++ b/crypto/asymmetric_keys/pkcs7_trust.c
> @@ -30,6 +30,11 @@ static int pkcs7_validate_trust_one(struct pkcs7_message *pkcs7,
>  
>  	kenter(",%u,", sinfo->index);
>  
> +	if (sinfo->blacklisted) {
> +		kleave(" = -ENOKEY [blacklisted]");
> +		return -ENOKEY;
> +	}
> +
>  	if (sinfo->unsupported_crypto) {
>  		kleave(" = -ENOPKG [cached]");
>  		return -ENOPKG;
> 
> -- 
> 2.53.0
> 

Clear enough despite drifts a bit from my expertise scope:

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
