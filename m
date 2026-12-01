Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142304;
	b=yS8V3m8ztZRCY6OqesH6zzCQ2/iIdvAyhwxK9WObzXrc26vxOCRz1APlhCFv0RrJcaB8
	 rjl7HSlbZh1CwtFIyaeSmhoHBRM28EwSB71Y1I6Le+WVq8GblNv/iJcW29YkMXycs8v0N
	 R0Nx0fycMWhqFfTp6Fr1pp3LfWQNRg0N5u98sUAffeS8EWjc5gviZIsUvusM0fWfrxGIQ
	 cJsYFAYTyHkkZqZogHvp6TZ8kgNCUxYL6sZIYgcm2Fr7q/KScogtbb346miGKbmNKwdns
	 h0wvQgYCvyM1SkUEtVjlQze1DITpxGRDHj5w4BK35E3fA5xZiKy17/nRlSyLzgLJ7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VjHuxP0sxh5k8OvwlkcxccTo7/F0STD+Jtrkt2z0szA=;
	b=NFUngCT2AASB0QNzpYAS4YGq4IbDVjty614/SINlNTP06nCHm+OdJD9sN0Je8qRm13bs
	 Vi/Fup4vIwIJk62lq9cunwzzdeajMFmmB0/u869lEIFVY4iX1sS69Va7iJRNsVVi3DtyL
	 rxn8POflQnX+2rt5IT2fr8MFqeFhM+ydH16WY/CkxpiZ3lFy1KnlVScywynKkCTSX37C+
	 KzCw1QEhl7pqKT58kII0FcLlPX58v272JSC+yPaGFKP199tEzuiulflmUSuVo3y1jdsNn
	 AJfqshFlU9+ImW7KL9pTshGSdelOAZ4SvwJBNwxkKumgKPwMdTMRP0zj9eleMh4+7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lznq4c3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D32E9606A32D;
	Tue,  1 Dec 2026 16:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lznq4c3+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C849F1F00899;
	Tue,  1 Dec 2026 16:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142304;
	bh=VjHuxP0sxh5k8OvwlkcxccTo7/F0STD+Jtrkt2z0szA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lznq4c3+hxB96B5f7tnQkX2EKoYSl3r7oFCgI3yWG8FNOPYAvQIKGyRMv4O/B3eUt
	 cIUsbdL5GrgwEzQE94LBkGEZ6rVEELE/pxMCM0ESAZs1n8HQtpzsOJxI9GQ9JW5S7y
	 igLeb6R5i7o6+jxlOlLZRwuAjHQnCoDSPvBaZbYQZ/jd3bhUutv174HKJh3R0j9d3a
	 mBU5zCUY25lfshoANMS5wbxBpOIqBN1KFpL6G408cu2+hyyNNxV7atXZAWTAsftVtu
	 2RmIcMEaYgnBdjUt1RRrj8W6tf/poQmu5K2X6OY90O17upVXNgUyPEtAcSDbpNxbbh
	 8IabjNN1lFCsg==
Date: Tue, 1 Dec 2026 18:25:00 +0200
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
Subject: Re: [PATCH 3/5] pkcs7: Clear the ->verified flag before checking
 trust
Message-ID: <aw703IvR6Ou2agnn@kernel.org>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
 <20261201-pkcs7-v1-3-ace9edcd1a53@pereq.eu>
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
In-Reply-To: <20261201-pkcs7-v1-3-ace9edcd1a53@pereq.eu>

On Tue, Dec 01, 2026 at 11:22:29AM +0300, Dan Carpenter wrote:
> The pkcs7_validate_trust() function can be called multiple times.  In
> particular we call it with the .blacklist keyring and then again with
> the trusted keyring.  The ->verified flag should always be reset to false
> at the start so we don't re-use the value from the previous call.
> 
> This doesn't affect anything after my previous fixes are applied but it's
> obviously the correct thing to do.
> 
> Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  crypto/asymmetric_keys/pkcs7_trust.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
> index 7f8b80c8488a..82ff3d2bb4ac 100644
> --- a/crypto/asymmetric_keys/pkcs7_trust.c
> +++ b/crypto/asymmetric_keys/pkcs7_trust.c
> @@ -168,8 +168,10 @@ int pkcs7_validate_trust(struct pkcs7_message *pkcs7,
>  	int cached_ret = -ENOKEY;
>  	int ret;
>  
> -	for (p = pkcs7->certs; p; p = p->next)
> +	for (p = pkcs7->certs; p; p = p->next) {
>  		p->seen = false;
> +		p->verified = false;
> +	}
>  
>  	for (sinfo = pkcs7->signed_infos; sinfo; sinfo = sinfo->next) {
>  		ret = pkcs7_validate_trust_one(pkcs7, sinfo, trust_keyring);
> 
> -- 
> 2.53.0
> 


Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

I have a fresh recollection of this code as I recently updated my old
patch set [1] and went through asymmetric keys while at it. Thus,
this sudden activity.

[1] https://lore.kernel.org/keyrings/awzN3mJnVJWckleF@kernel.org/T/#rc8d0baf69de43237c2f29a2edfa1c36e11e3035b

Br, Jarkko
