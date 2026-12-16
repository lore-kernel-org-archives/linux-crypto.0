Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458139;
	b=Z7Hcc3VxEvzcxwpsItQWP9lP9aJj9upHMn2UfF5fOFPGDLFW6DNbEWR8Du1PhOQmmOnR
	 bGsX91BrExDxUIbBIjWxUi7p6X4q92w8m69iTMwHgved+VuP+Syc54kkMEymHWEmafbNG
	 hv6EHjuz1+Ci1IjU03U/MQJlx0Xfpot+F2Q7YCvRNuQZVhMUf6CJEioWBCdTK/pRjpQ1a
	 CmwOoYTUD55No1oDPFhYuK2tuwwR5PwUnAayyFQXZk98ve3UfsrP7agvVrmuYpkYUCqEU
	 rtzYIc9hguXtDHP+1d8ZMORSt/limm/J5IFqg5Ln04zIocQhcJq9TmMDbkW3Cr+FOMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l4dFs2hvV6n/5Fc+JoMmtkbjyUDTUd53n8cyZ6VE2FE=;
	b=1lI3zD8eGdzni2EHVflQUzzBqtJqHWM+as7kGi2eCiuCPYY1vUcPl6r6/oKNI96Vsu5a
	 eajure/j2Myn7y+VG0QlO8jFWe/5EFGQ6RrOxk+1uh7mTqFqUngAHzyVgp2MQQxcEDZCI
	 Nnd9wfD0VhSXEw6CDWf1Su2y2x63s467BVSeKvvRjyMHk46ZweBnlhD4evgkjMPpO7J+H
	 f5CoFJXYViqx+u6D4aqNnUE5NWPpBCMbV5rI439HTfw+FSX6LWCLxRx4zvtfOTq+WWq1s
	 QIxfHWy92l6PBsZdD2epLR3Q7u3N2SEqgipczBMpt29nme0buqBAEP2waRrm+qymgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5kzahLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6046E606A338;
	Wed, 16 Dec 2026 21:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5kzahLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282A01F00936;
	Wed, 16 Dec 2026 21:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458139;
	bh=l4dFs2hvV6n/5Fc+JoMmtkbjyUDTUd53n8cyZ6VE2FE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5kzahLrGX3Gj012z4oBBKFrcJqh0aGUaXO9vk/1/J24hlBjyjErFhESGjwCcITu9
	 0F1t628kiXUvy4Xs9tBV4Dp5De5s+g/g/lV3bqKBoAOwJeoRi1NgVnpsiHGMQeLLEF
	 CpBfuYUE3wncqcfzyQmHEFvnRNfNrmL+HrXlIcCISQySDtIUg5GGDFfy90kkdEz/jy
	 GilaMVJsAszSXsx9/sqXGGj97wbNwMP/zIQXc5RIDnLrWtiu7DerYBbWccJVEgKbeg
	 0iNYEiVQn6sI1aGUwFDIgSfI790NMv5aUBOu2rS3L8aYM1qU1VgwPQSZ5KEDi5AeWe
	 KhNJFB4UhmDSQ==
Message-ID: <sashiko-outbox-274039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 26/37] KEYS: trusted: Recognize optional TPMKey
 fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 A. Donenfeld" <Jason@zx2c4.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "sigma star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit
 Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261216210111.2704474-27-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-27-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 21:55:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KEYS: trusted: bare SEQUENCE OF in tpm2key.asn1 rejects empty
  sequences
--

commit 59bc3fe36296f7bd8a922193d920ed55231717ec
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Recognize optional TPMKey fields

This commit extends the TPMKey ASN.1 grammar to recognize optional fields,
rejects unsupported authorization and import forms, validates the parent
handle encoding, and stops falling back to the legacy blob format on
ASN.1 decode errors.

> diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trus=
ted-keys/tpm2key.asn1
> index f57f869ad6006..d15dfcf593a5e 100644
> --- a/security/keys/trusted-keys/tpm2key.asn1
> +++ b/security/keys/trusted-keys/tpm2key.asn1
> @@ -5,7 +5,26 @@
>  TPMKey ::=3D SEQUENCE {
>  	type		OBJECT IDENTIFIER ({tpm2_key_type}),
>  	emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL,
> +	policy		[1] EXPLICIT TPMPolicySequence OPTIONAL,
> +	secret		[2] EXPLICIT OCTET STRING OPTIONAL ({tpm2_key_secret}),
> +	authPolicy	[3] EXPLICIT TPMAuthPolicySequence OPTIONAL,
> +	description	[4] EXPLICIT UTF8String OPTIONAL,
> +	rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL ({tpm2_key_rsa_parent}),
>  	parent		INTEGER ({tpm2_key_parent}),
>  	pubkey		OCTET STRING ({tpm2_key_pub}),
>  	privkey		OCTET STRING ({tpm2_key_priv})
>  	}
> +
> +TPMPolicySequence ::=3D SEQUENCE OF TPMPolicy ({tpm2_key_policy})
> +
> +TPMPolicy ::=3D SEQUENCE {
> +	commandCode	[0] EXPLICIT INTEGER,
> +	commandPolicy	[1] EXPLICIT OCTET STRING
> +	}
> +
> +TPMAuthPolicySequence ::=3D SEQUENCE OF TPMAuthPolicy ({tpm2_key_auth_po=
licy})
> +
> +TPMAuthPolicy ::=3D SEQUENCE {
> +	name		[0] EXPLICIT UTF8String OPTIONAL,
> +	policy		[1] EXPLICIT TPMPolicySequence
> +	}

[Severity: Low]
Do these bare SEQUENCE OF definitions reject valid DER blobs that encode
an empty policy or authPolicy sequence?

The ASN.1 compiler turns a bare SEQUENCE OF into a loop whose first child
match is mandatory, so asn1_ber_decoder() returns -EBADMSG on an empty
sequence (30 00).  Since tpm2_load_cmd() propagates -EBADMSG for ASN.1
SEQUENCE blobs, add_key() fails instead of handling the empty sequence.

Wrapping the element in a single-member CHOICE, as in commit de540915632c
("crypto: asymmetric_keys/x509 - Accept a certificate with an empty
subject"), allows empty sequences, with container-level actions placed on
the enclosing field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org?part=3D26
