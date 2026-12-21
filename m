Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836627;
	b=RsRr9kkTXxs2B1GBmmE+ErJBwOoaMxsY26ac1KHTs3PjD0bjtGm2dtmBZuqU23z4kjIn
	 m7Ig51qhAoTg73Mx/4XpLvloeIgd5cyXOq5OGI4VPLwAHv4/I3U8GhsBz1/Bj3OZmTkiW
	 hY64oMstpsE/Qe1L74Rgkd5yEMM2nk/wEEBUODY0/2M6Njy1+LfpkuwrPCP0Rflb/fIsz
	 UdeAg/ukfygg0q+NyRE4p+tqIFQ0gWv5WbJlZaxFOB77QyAGDffqEsebcw1EcwtUZILTd
	 YUw/EZMbZXg4CS74w/FTCAMzFFZUIrryMvtfKzAkROvHqjasxjH/cNYNLjueIFfLXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H364Oclg66fVFErtpD8/E6G8262nW34pILKHqd0poNU=;
	b=KddMy8g1iawKAQDk+bJRPCa+sryTntJ9fJ7Ece1HbIe0HkOKHz9pUByKgzKe///Dh54t
	 TOFBlO5xCAlcL+e9+RDw0IV8UNaQIgC9zybSP78xf6IyKxYSLkf+lV/zC/k1F8uHFwze5
	 9jScTh88tn9MWf59ciigTL9cGD/XC+8MyfrGWaJLLJatwk04BEx4a6H5vBNLR8E2dEZ7h
	 x5CRIn53IPzPbFgvvlW/ZoyHhjJ49zGUESm4+rcVnCcI32yAlVQFi3Mu9guqTyCTnrGgS
	 0r60OqbJHNo4z//QfJWMVbf0H5Ke4Xx6k+8DJol0vFz8F2HDLmXMrgikqytx7vLjnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtR69ATF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9FD606A33B;
	Mon, 21 Dec 2026 07:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtR69ATF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D891F00AE8;
	Mon, 21 Dec 2026 07:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836627;
	bh=H364Oclg66fVFErtpD8/E6G8262nW34pILKHqd0poNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtR69ATF0U/v1OsmwdFW55voDPjgVEF/gw1gjFX8mCOHIOJfZs351vSDEZCN3QD+X
	 7Ugry+mmIkJVjONjMdz9v6Dx+tHdUaS6c1SFRs0uOk7fJdD0aCYJ+aCmHVrqpENSYb
	 7zVJXf/+cztfDO3EdMSwEMfZ/nWSfrdnJ9Eajs+CRO6WHkrax3lte3QMm/SLU8KzKY
	 5JV46I+gKQvTo8nLeCfPWuMfkJqSVwqWS0vrnL03FB/cmGiOOVJ2o/s4HF/EcQTYRi
	 /7PRLXlRJ6s2KjGsMoi3ruMLN2XsKeFXxdSbmMwdNKFW5/VgNbFyP5eXWzL0RSxbCR
	 kVLMGdBfJRZsQ==
Message-ID: <sashiko-outbox-281050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/15] tpm: Copy only modified data in
 tpm2_save_space()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ard
 Biesheuvel" <ardb@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1Mg?=
 =?utf-8?b?R1JPVVAp?= <chleroy@kernel.org>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jasob
 Gunthorpe" <jason.gunthorpe@obsidianresearch.com>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Kees Cook" <kees@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Nicholas Piggin" <npiggin@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Stefan Berger" <stefanb@linux.vnet.ibm.com>, "Jarkko
 Sakkinen" <jarkko.sakkinen@opinsys.fi>
In-Reply-To: <20261221065150.3010904-3-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
 <20261221065150.3010904-3-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:03:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tpm: tpm2_load_space() drops original session handle on
  mismatch error
- [Low] tpm: missing Fixes trailers for session bug fixes in
  tpm2-space.c
--

commit 9e829891f94ddb65b4efc7feabd4320a95fa6a7b
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

> tpm: Copy only modified data in tpm2_save_space()
>
> Even a single live context costs two 16 KiB buffer copies in each
> direction. Load directly from the per-file buffers. After saving both
> objects and sessions, copy back only the bytes written to the workspace.
>
> Skip the saved context of a missing session before loading the next
> one. Leave error cleanup to tpm2_prepare_space() and tpm2_commit_space()
> so that the same handles are not flushed twice.
>
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

[Severity: Low]
Alongside the copy avoidance, this patch fixes two pre-existing bugs:
advancing *offset on -ENOENT in tpm2_load_context() so subsequent saved
sessions in the space are not lost, and removing the duplicate
tpm2_flush_space() calls in tpm2_load_space() and tpm2_save_space().

Should this carry Fixes tags (or split the bug fixes out) for stable
tracking?

  Fixes: 8c81c24758ff ("tpm: fix use after free in tpm2_load_context()")
  Fixes: 4d57856a21ed ("tpm2: add session handle context saving and restori=
ng to the space code")

[ ... ]

> diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
> index 8985d44f3f7d5..c624208f4a1f5 100644
> --- a/drivers/char/tpm/tpm2-space.c
> +++ b/drivers/char/tpm/tpm2-space.c

[ ... ]

> @@ -187,18 +185,16 @@ static int tpm2_load_space(struct tpm_chip *chip)
>  		if (!space->session_tbl[i])
>  			continue;
> =20
> -		rc =3D tpm2_load_context(chip, space->session_buf,
> -				       &offset, &handle);
> +		rc =3D tpm2_load_context(chip, src->session_buf, &offset, &handle);
>  		if (rc =3D=3D -ENOENT) {
> -			/* load failed, just forget session */
>  			space->session_tbl[i] =3D 0;
> -		} else if (rc) {
> -			tpm2_flush_space(chip);
> -			return rc;
> +			continue;
>  		}
> +		if (rc)
> +			return rc;
>  		if (handle !=3D space->session_tbl[i]) {
>  			dev_warn(&chip->dev, "session restored to wrong handle\n");
> -			tpm2_flush_space(chip);
> +			space->session_tbl[i] =3D handle;
>  			return -EFAULT;
>  		}
>  	}

[Severity: Medium]
Does overwriting space->session_tbl[i] with handle here drop the original
session handle from cleanup and leak its TPM saved-session slot?

When tpm2_load_space() returns -EFAULT, tpm2_prepare_space() jumps to
err_flush and calls tpm2_flush_space() -> tpm2_flush_sessions(), which
only flushes handles still in chip->work_space.session_tbl.  Replacing
space->session_tbl[i] with handle leaves the original handle unflushed.

Because src is left unchanged on failure, the next command on that file
descriptor reloads the same blob (now flushed), gets -ENOENT, and commits
src->session_tbl[i] =3D 0.  Once cleared, even tpm2_del_space() on close
cannot flush the original handle, leaking its slot until TPM reset.

If handle matches another slot in space->session_tbl, overwriting
space->session_tbl[i] also causes tpm2_flush_sessions() to flush it twice.

Calling tpm2_flush_context(chip, handle) directly (when handle is not
already in space->session_tbl) before returning -EFAULT without
overwriting space->session_tbl[i] would let err_flush clean up both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221065150.3010=
904-1-jarkko@kernel.org?part=3D2
