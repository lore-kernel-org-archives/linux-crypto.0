Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552508;
	b=xVvPFOxptqsOjYF3hKH6mzzOoc12Mopy5z5qp2ZfmPpkZwmr4LChSUX+6/+buer4JE9u
	 yiSq7Q4Z27rZVtdRSlqGy+yS82u7wdQPNtuBNq1REQJynQcOuLMVlLQtQBKTirNupCXGi
	 WvvvjWSpT0FZLwXNaEMcI4JApq5vFKLUzuGlW8WSoF9uav1rhlgGyD8R4W1QpNjH5PTCN
	 ZYMbdlxFbrWjQtgXLyCVsq9OPu8x8TuvvaVtqLicBXEy8gJPaUcgwY36RdpPf7L/Pks4B
	 oDXkZkE9wN1rWDIinMh8Ekp7jp/5pdrm2f6V1rh8xVljG17IHbkycZfbZGyBMNTXvJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HcEHW3RuMLZmiKpvCh9hXA4rjMRH2ziDzh5upVnDCZs=;
	b=xi5v1MAFBIvHUnIJm9pOY1S3KMqolbIXRN1HOrbK0urXVd8urR2ZP95FnQpmVCiP+YCu
	 1D3ZuCA+/cEHRhOhnMRF54ERtBfid/QkO1WS6GyIw7RqYITFFgbDx6V3fgPGNgwSnBiJg
	 zWJth1mVCX/BVkgMb4lLRQgkHkAHOFLIyAR3Av99PcPdCRpZw8F/yDOhEguxV5QrHuQ3i
	 mDfBpi/t+8L7/WEgc4S1WyNVozOc6H+o1H1HonA6ArImwVBRZAGMBL7uLzhDf0B7RY+Gl
	 Eear7vmT/HVFBtgM3p3vhh+wC1xsPB7tn88GmbrZFLksQ9I3luY/xF/DhkCQx9CMZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOtD6fPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D407606A31D;
	Fri, 18 Dec 2026 00:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOtD6fPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775F81F000D9;
	Fri, 18 Dec 2026 00:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552507;
	bh=HcEHW3RuMLZmiKpvCh9hXA4rjMRH2ziDzh5upVnDCZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOtD6fPaIQWmRg5kf0XKA7GbkDyi1efiN5ZS4dBK8Rxg7g3xXfOSlim5Q/SAfaC0K
	 zxYceem/xqWcVx1sIMgnIXHutLPRsIbLjPjtFyrM/1/wFsZYSaBH2AJAj/Hz8FtVlr
	 KT/PwUNSZ8Ddf1lc33jcuOkMi9epzwrESfBr0381TeIOGGPktBB731DkcecHt88SoY
	 nyhI5z3KjoTahdrQcXWkAFDbH9bmDHaTIQMSclMR77I0rX5C4zFxYuFemkQHRjm8Mt
	 Nm3ZbGPaYbstTEGFvpFFpmnRpYZGv9qFFrffM5xOhM0Nx2v79l8MshR0uhuNXUjoqa
	 0g6XcRpmG1gZg==
Message-ID: <sashiko-outbox-276458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/38] KEYS: trusted: Allow TPM2 blobauth up to the
 largest name digest
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Matthew
 Garrett" <matthewg@nvidia.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Sumit
 Garg" <sumit.garg@kernel.org>, "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>
In-Reply-To: <20261217235106.2732079-14-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <20261217235106.2732079-14-jarkko@kernel.org>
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
Date: Fri, 18 Dec 2026 00:08:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KEYS: trusted: getoptions() rejects 40-byte non-hex TPM 2.0
  blobauth
--

commit 718b19345f0e4cb332e1223d90761486dcecaa25
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

KEYS: trusted: Allow TPM2 blobauth up to the largest name digest

This commit enlarges the TPM 2.0 blobauth and HMAC passphrase buffers to
TPM2_MAX_DIGEST_SIZE and validates blobauth_len against the selected name
hash algorithm in tpm2_seal_trusted().

> diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/tr=
usted-keys/trusted_tpm1.c
> index a8dbe2cc77fd6..a757231f4d288 100644
> --- a/security/keys/trusted-keys/trusted_tpm1.c
> +++ b/security/keys/trusted-keys/trusted_tpm1.c
> @@ -757,16 +757,12 @@ static int getoptions(char *c, struct trusted_key_p=
ayload *pay,
>  				break;
>  			}
> =20
> -			if (is_tpm2 &&
> -			    private->blobauth_len <=3D
> -			    sizeof(private->blobauth)) {
> -				memcpy(private->blobauth, args[0].from,
> -				       private->blobauth_len);
> -				break;
> -			}
> -
> -			return -EINVAL;
> +			if (!is_tpm2 ||
> +			    private->blobauth_len > sizeof(private->blobauth))
> +				return -EINVAL;
> =20
> +			memcpy(private->blobauth, args[0].from,
> +			       private->blobauth_len);
>  			break;
> =20
>  		case Opt_migratable:

[Severity: Medium]
Can getoptions() reject valid 40-character non-hex TPM 2.0 blobauth
passphrases?

Previously, private->blobauth was 20 bytes, so raw TPM 2.0 passphrases
never overlapped with the 40-character (2 * TPM_DIGEST_SIZE) hex check
just above this hunk:

security/keys/trusted-keys/trusted_tpm1.c:getoptions() {
	...
			if (private->blobauth_len =3D=3D 2 * TPM_DIGEST_SIZE) {
				res =3D hex2bin(private->blobauth, args[0].from,
					      TPM_DIGEST_SIZE);
				if (res < 0)
					return -EINVAL;

				private->blobauth_len =3D TPM_DIGEST_SIZE;
				break;
			}
	...
}

With private->blobauth enlarged to 64 bytes and tpm2_seal_trusted()
allowing up to 48 bytes for SHA-384 and 64 bytes for SHA-512, a
40-character non-hex passphrase now fails hex2bin() and returns -EINVAL
instead of reaching the raw memcpy() path.

Only returning -EINVAL on hex2bin() failure when !is_tpm2 and falling
through to memcpy() otherwise would preserve 40-character hex decoding
and TPM 1.2 validation while accepting 40-character TPM 2.0 passphrases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217235106.2732=
079-1-jarkko@kernel.org?part=3D13
