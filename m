Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467000;
	b=GbzHWb6f/lwzH85zaN/qfbhu+VGQFET6ECFy/UK5vT3x9RPNdOn/4JUFV2nHHyZA7fsh
	 FcV8kZVD16d+lktBST/snQBBpbqLiy3mnxmuyQ6A8Z2FR8h2L/SxGQoP/VmX73RhsFQXG
	 FtwJfgZ2si2LPloml2Fy78ycBGMlAx/0LcCgYa0hfq+f5x43MBn8xotmcQjQ+BPWU6lzk
	 zyE5KnHzhEiEyyeuhf5+upZEUDKw0YB8UuomF2tYgItffOJJS9kTa9Uvd9ae9/hgFh4qj
	 5i+yUcws4BOnPDE3IFpnwzrJv0cl5MEKq9MQ2I2fDJK/quugK3H5DS8anT6Kxyun4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qI0JKdazDk9rCFTr5fLFz+6EGMUOJRqFyLTLLG+Pano=;
	b=ntiEH4JqZEr+nwHPVvPjDCiCBZBd78nxImjtnufvymX2G4W0i40Zt7GPaq0CxDS3XBCF
	 nV2hn4Cuvhy2NUjgEIh7cTszvPKeL+0nkLNR4y/tH9r40ByhkUWaoi9RuG0KeJguCGbFM
	 t+t0anfJAYcE8oMEL3AvFEpB3CMgF1JtOKkhxR9j9OVjUMw/ZrjEfAJA7e+afGyHg7kwH
	 3m65HjDs5R8PXeHH/yvIi3uoSy5T/XSRY1CpqVIoWGt0anVlMF1YXCJG3rM4JH0tu5ItF
	 BKpGAUY6t+J37YOVM/sBoMUxRsy2lMtu0+azufMXcQsfMaabSqmivkBlOLsgNzzvCYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlEMeWQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820E6606A31D;
	Thu, 17 Dec 2026 00:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlEMeWQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE49E1F00936;
	Thu, 17 Dec 2026 00:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467000;
	bh=qI0JKdazDk9rCFTr5fLFz+6EGMUOJRqFyLTLLG+Pano=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hlEMeWQq1a/oKDnpwNBqH39eIXVM9DUpnUfMIT1hynk/F/YJcM18tmBlFSTQLI782
	 MbNHAUfCTC8K0JLQY9Ct9jelooclfxCHdl36cNt3PNhDQvD3a/1azFfjBR+z4T5r1U
	 Hjr8vmIGF9pAhRak3VMuBN1K6qiRXf1oficrdZO8BJp2R8MT4qXaaolj2l4NCLYh70
	 RxsKurcv8fz1tNI7F6pZA7D8kjL8CGJFjXClQzZTkBeVlSFwLZ/kEvl7EqQGvvR7ib
	 5ny4EFLRfXXbrCSmPtPlQT1XjkI5GeIqMNqRqz3DXgoECd3u9WnzJhAvprZ9+Py350
	 OIbfV3fMLJckw==
Message-ID: <sashiko-outbox-274231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 22/37] tpm: Allow persistent hierarchies in
 tpm2_create_primary()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: "Jarkko Sakkinen" <jarkko.sakkinen@opinsys.fi>, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Hannes
 Reinecke" <hare@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Paul Moore" <paul@paul-moore.com>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "sigma
 star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261217000802.3450604-23-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <20261217000802.3450604-23-jarkko@kernel.org>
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
Date: Thu, 17 Dec 2026 00:23:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: Missing volatile MSO check on keyhandle in
  tpm2_parse_create_primary()
--

commit 8b1f7a404aa5d54290d974c72b0e9f844c75ef8b
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm: Allow persistent hierarchies in tpm2_create_primary()

This commit restricts the NULL seed name check and public point caching in
tpm2_parse_create_primary() to TPM2_RH_NULL, and protects non-NULL hierarchy
calls to tpm2_create_primary() with a salted HMAC session when
CONFIG_TCG_TPM2_HMAC is enabled.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#sect=
ion-3.1.8

> diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
> index dc6239395cd7b..a5227d3cabaee 100644
> --- a/drivers/char/tpm/tpm2-cmd.c
> +++ b/drivers/char/tpm/tpm2-cmd.c

[ ... ]

> @@ -1101,22 +1103,35 @@ int tpm2_create_primary(struct tpm_chip *chip, u3=
2 hierarchy, u32 *handle, u8 *n
>  		},
>  	};
>  	static_assert(sizeof(body) =3D=3D 40);
> +	bool protect =3D IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && hierarchy !=3D TPM=
2_RH_NULL;
>  	struct tpm_buf *buf =3D tpm_chip_buf(chip);
>  	int rc;
> =20
> +	/* The NULL primary bootstraps the salted session itself. */
> +	if (protect) {
> +		rc =3D tpm2_start_auth_session(chip);
> +		if (rc)
> +			return rc;
> +	}
> +
>  	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY=
);
> +	if (protect) {
> +		__be32 hier_name =3D cpu_to_be32(hierarchy);
> =20
> -	/* primary handle */
> -	tpm_buf_append_u32(buf, hierarchy);
> -	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
> -	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
> +		rc =3D tpm_buf_append_name(chip, hierarchy, &hier_name, sizeof(hier_na=
me));
> +		if (rc)
> +			return rc;
> +		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
> +	} else {
> +		tpm_buf_append_u32(buf, hierarchy);
> +		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
> +	}
> =20
> +	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
>  	rc =3D tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
> +	if (rc)
> +		return rc;
> =20
> -	if (rc =3D=3D TPM2_RC_SUCCESS)
> -		rc =3D tpm2_parse_create_primary(chip, buf, handle, hierarchy,
> -					       name);
> -
> -	return rc;
> +	return tpm2_parse_create_primary(chip, buf, handle, hierarchy, name);
>  }
>  EXPORT_SYMBOL_GPL(tpm2_create_primary);

[Severity: Low]
Should tpm2_parse_create_primary() validate that keyhandle has
TPM2_MSO_VOLATILE before returning or flushing it?

tpm_buf_check_hmac_response() skips the 4-byte response handle when
computing rpHash, so modifying objectHandle alone still passes HMAC
verification.  On the HMAC failure path, tpm_buf_check_hmac_response()
checks tpm2_handle_mso(handle) =3D=3D TPM2_MSO_VOLATILE before flushing, but
tpm2_parse_create_primary() does not.

With CONFIG_TCG_TPM2_HMAC enabled, a bus interposer can substitute the
cleartext chip->auth->handle from the command as the response handle.
tpm2_flush_context() then flushes the active session while chip->auth
stays populated, breaking later HMAC commands and leaking the primary key.

Rejecting keyhandle when tpm2_handle_mso(keyhandle) !=3D TPM2_MSO_VOLATILE
(without calling tpm2_flush_context() on it) would close this gap on the
success path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000802.3450=
604-1-jarkko@kernel.org?part=3D22
