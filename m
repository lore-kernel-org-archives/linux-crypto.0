Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142175;
	b=AfAW+Bki49FKnltrIKRSbdHu/YaGX59itcTX4Fms2D6HwEKDldGHCksOFffpKI66r/dy
	 KIXhy5Y0o8JF8NIRUSpW3OMa+HQ/YWMDfH1iRpK90pc8VzDMUDf5nXrTum/t4awNoB7/k
	 5m+vqavYDZvgl7X3KsURYC1DQo+EaDa3CGELIaeodD7+Lrw4vgEv8yXoW1PjwMfrpZugD
	 tpazpC2MFbI8mumWrVJ16vXe+v4q1PqFCisrfGb8jHASuGNf/3vte6ZRSB1zu4K7SbE6B
	 xh+pHiduBq8DVMewireSwGrNNRZZCJKpbI8CdxcbrdPboBiHb8/Et8/Yh040MvKi8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142175;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=++CSODyoOXjaGvbqqlIh3RmPthzUdqZpddJiunCZ1jA=;
	b=PERp5WvPD/W1Id2GOwIw+fE408OWTBYBBKPaSw+5wPhtqcpTPqEdFqhryt30BI6tx8c1
	 jLAA0b5z4iTkUNDKxfhPbRnYcxYYv/lAVTdNo79Nv+Vo/S3Nz0nyRqTgHHWlDguJW87j/
	 r12ItrK4HPrGIeM7PBQofHGYkYYaKj8plA82/Hg3FZbWwnoGm1Fu1xP7SUwdGahpqTsFx
	 dTrH+OBdMVIn4BqY4an0rs4sFEOcTAk567xJRKurJWAzmxy1V5uEK1b43GwVqfEEpaj4F
	 uWjMjw/MeCEQ+LperwCtcCoEuloTzhPOPQycjhEAlT18HmNQFke+1lVnNIrJE8ofx/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXQB3H8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C7819606A332;
	Tue,  1 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXQB3H8A
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 960711F00898;
	Tue,  1 Dec 2026 16:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142175;
	bh=++CSODyoOXjaGvbqqlIh3RmPthzUdqZpddJiunCZ1jA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KXQB3H8AQPbeW1DhEDZ3uLD/6lNReLhVxn4+2mnBziT3nXjBIzrC8Wz+6OYeR5K6g
	 mjuvT3bRWg6/LfTAE1LOjBG2l5zebxkoeXPvMsYUVwgRN1q4eO3P5R/5qWa7dWB7BS
	 nDOibtJqHGvHuokERzqOFwJmNCrxnuUhje8qjUUOKDTYaiHHBGdJbxugZwafF/cMpp
	 PkmGhywJ6NXw87E2Yud4PnzyZu2gaRsl/7Uzfa2ufrmQlKXez+JKOtYbaNgq8dLHHn
	 zKb6FJv8CGj1N5halltJr/zJz50qNBatKqX24yhl6UZObCoAwCPg/OgOSLVHqPcIlQ
	 c9qDCN9bxkJpA==
Date: Tue, 1 Dec 2026 18:22:51 +0200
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
Subject: Re: [PATCH 2/5] certs: Fix error checking in
 is_key_on_revocation_list()
Message-ID: <aw70W6S8afpk3WXn@kernel.org>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
 <20261201-pkcs7-v1-2-ace9edcd1a53@pereq.eu>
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
In-Reply-To: <20261201-pkcs7-v1-2-ace9edcd1a53@pereq.eu>

On Tue, Dec 01, 2026 at 11:22:28AM +0300, Dan Carpenter wrote:
> The is_key_on_revocation_list() function is a bit unusual because it
> always returns errors.  An -EKEYREJECTED error is bad, while -ENOKEY
> means the key was not on the revocation list and that's the success
> path.
> 
> It works by re-using the pkcs7_validate_trust() function to find the key
> in the revoked list.  If the key is found that's bad.  If it's not that's
> good.  The problem is that pkcs7_validate_trust() gives up early with
> -EKEYREJECTED when it encounters an invalid signature.
> 
> We could write a different function that doesn't give up instead of
> re-using pkcs7_validate_trust(), but in practice a key with a bad
> signature should never succeed so just treat that as revoked and return
> -EKEYREJECTED.  Or if we hit an -ENOMEM in a non-malicious situation
> then we are already scuppered so rejecting the key is fine.
> 
> Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  certs/blacklist.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/certs/blacklist.c b/certs/blacklist.c
> index fa561c12eabf..abadeeb5baa7 100644
> --- a/certs/blacklist.c
> +++ b/certs/blacklist.c
> @@ -294,6 +294,8 @@ int is_key_on_revocation_list(struct pkcs7_message *pkcs7)
>  
>  	if (ret == 0)
>  		return -EKEYREJECTED;
> +	if (ret != -ENOKEY && ret != -ENOPKG)
> +		return ret;
>  
>  	return -ENOKEY;
>  }
> 
> -- 
> 2.53.0
> 


Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
