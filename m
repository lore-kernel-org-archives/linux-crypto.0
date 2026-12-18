Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.93.131.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593639;
	b=3wfgWQis12ZlZsmG4wsUfV2P6dXS1p3Ty/TeJ9TSGwIM4o6KU9SFAkmiytn3yOMZqHEw
	 8WPhYmjOzXIsnqmfgys+q6bkt1TqIzd9rCqFynfgpTL3c66588nMjDlDGh/f6MDSUHxbg
	 ute7nI0g54qVJ0KD0ZWIyeIdiY50oYFME/YT+ufKnAmdjXUz9/LCgKTTH0Le+aF5u7UAV
	 xGDoi6rVbyZYh9s77VQqwYwHItek0FteCMHneRWXrMn+qMyv4aG63p7w8oj8I4hRw5UVk
	 vDaJ1Tqv71w7XHRnLemaJY/D2ZYygP/H3oId0heTWMorKBKk9sWmIVNYgttkXwl1ktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593639;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=DeCOBZjjMOPPkZVYhhKSTFqdbMrjrCuRFEvpOf/eJkI=;
	b=Wh3BD9wUlgKm5i4eJj5hTKiL9AM4qLqKLfC91S/tSrNvgCG9CqBMcCYkwx6SDeEQdZMk
	 gAULpyAE2q6KIAoHiuSfUQICMy/4j3vpH969bGlnqFt+n/LQ7CI2X9d1OgopUBsuw3NIv
	 reG5JYFUbB5lFS4RnRnwqrnOy2KxVkps4Ql51yW7kBP+FYezuMjCcnHqUlClbEqEbYG0g
	 f6oxrZ8wj0y0sIXsYa+giuWTvj2PpReZTMFVqrDvxNVILDk5TkzQPLncSRAwn9ubcaITR
	 XugZXL3z1WAbyvHVRrxFL5NrPbOJ4PzoD2k1LUHmLeCI0HHXRofr3QzLKT//Pt7iISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=earth.li;
	spf=pass smtp.mailfrom=earth.li;
	dkim=pass header.d=earth.li header.i=@earth.li header.a=rsa-sha256 header.s=the header.b=XK3W98Ob;
	arc=none smtp.remote-ip=93.93.131.124
Received: from the.earth.li (the.earth.li [93.93.131.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92379606A32D;
	Fri, 18 Dec 2026 11:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92379606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=earth.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=earth.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=earth.li header.i=@earth.li header.a=rsa-sha256 header.s=the header.b=XK3W98Ob
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=earth.li;
	s=the; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:
	Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=DeCOBZjjMOPPkZVYhhKSTFqdbMrjrCuRFEvpOf/eJkI=; b=XK3W98ObtUqzsjBmue2V064x0o
	/oWaA/mkpZXi0jSXUmbqCv/favdZnTdp1YBjzSDUqquKaaEa9fKneL/OFVBdRyxWTHMmOqZN48uay
	vsiF2ajDFpq1QLjXTvoSqtkmLcVmdWaD4cV79Q4NDba/Io2QGrmojzYOawtzzKyf+J3lg0o5y60D5
	sM4dI0EsPAXjYUUgUxvc4Z7D5MuU0luuriWB4Q9qLb8BZIaFpZrhM6Xr68pFpsYke0p5vwxEl4TMy
	hAfrgj2pn8Tgkt4QEXejITMlx1D1xhBhTvwn1dqkuj3hXnZnQF4o+LxU9fwfSWxxG2uUC8baUlPdi
	KpCNL85w==;
Received: from noodles by the.earth.li with local (Exim 4.98.2)
	(envelope-from <noodles@earth.li>)
	id 1xeWDP-0000000CO5u-01st;
	Fri, 18 Dec 2026 11:33:35 +0000
Date: Fri, 18 Dec 2026 11:33:34 +0000
From: Jonathan McDowell <noodles@earth.li>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 01/38] KEYS: trusted: Validate public_len before
 reading key attributes
Message-ID: <ayUaDmI4FQd0nw1a@earth.li>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-2-jarkko@kernel.org>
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
In-Reply-To: <20261217235106.2732079-2-jarkko@kernel.org>

On Fri, Dec 18, 2026 at 01:50:29AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> The objectAttributes field occupies bytes 4 through 7 of TPMT_PUBLIC.
> Reject shorter public areas before tpm2_load_cmd() reads the field.
> 
> Cc: stable@vger.kernel.org
> Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Reviewed-by: Jonathan McDowell <noodles@meta.com>

> ---
>  security/keys/trusted-keys/trusted_tpm2.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
> index 30188a0ec676..621f8ffba17e 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c
> @@ -425,6 +425,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
>  	if (private_len + 2 + public_len + 2 > blob_len)
>  		return -E2BIG;
>  
> +	if (public_len < 8)
> +		return -EINVAL;
> +
>  	pub = blob + 2 + private_len + 2;
>  	/* key attributes are always at offset 4 */
>  	attrs = get_unaligned_be32(pub + 4);
> -- 
> 2.47.3
> 
> 

J.

-- 
Just because I'm paranoid doesn't mean they're *not* out to get me.
