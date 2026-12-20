Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730226;
	b=tvweD5watQ9or8+e+EIwhM0RBP4aoWNsyMY2Ryg44XzzDoq2ct9R2+WW9Mfh4VJLHMi7
	 BKUViPtI3F6L6eIYayf/Bw2LM2Jxb4Wv7ByBGRB00EDAVn1JDnkVr3jXpbsRtYsA9mdbx
	 QLFi0/R6++piyh0Q+sTEJlD2WWxj/t1BQGn7EOetsA15gdb/HxCnEJ2upPPijki2L2lWx
	 a6/ySUVrfdnhHYOxC21sqREPlgf63Cq7CSMIfr5X0U0ANoaGxF6uxcYiEkr1mKi2JLe4X
	 0kc/iIjFDLVCkV8XbpD58nBkhVt1TPfdPUcBzDFQcZd3OPck9j2h9xXaJ7HquTOloOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zJibB8LkwRM4neIQGH0l0FdH5T46o/A93z5Jmy8tI5I=;
	b=0LcToGpTZhosrbkYUucofrgY6KEjet3klwCvLz32UdYq7W1aCICFqv4XPvk1QM7jK5Um
	 r9Fh6re+WXbgOdo87XuqPTo3cPtIQF6GKkblsq+ZJzd2UUDSDyucdK7eUAYK1lLwXcoaF
	 Jag8otLv9m6BMh/U9Ga90N4ODUbJ9bH63w41LMyi/DsvDUD4csNAWJMdsBaPRlcSdAIkE
	 lOVmJPIAAsGxi4CUPRwjJwN9F8YU7wGGDbZhCB0y8PxcLrAriXwdITBMyBeE6PtS1OT02
	 XeY5APzyxSRuVX4QnkLRGjmryz1Mlt0Bli7VAihHxvAP+H0s9lspA2b7YZ/HU5fjgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqgGePYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A753606A33B;
	Sun, 20 Dec 2026 01:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqgGePYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45C51F000D9;
	Sun, 20 Dec 2026 01:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730225;
	bh=zJibB8LkwRM4neIQGH0l0FdH5T46o/A93z5Jmy8tI5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WqgGePYDo7j4SWLZOzVdm5oXDaMdvh7oc8Yied2AKHBvfhh40sjOfFYawrWmHPr+s
	 sm0xDRk1tb/GH453fPcVuHRK2rUqvVzJgbOxuZ+xjsh5l1sftFzeuNpSBc4orOKNfs
	 NThZZ1sLLMscbLpfzF2IsLYc3UzkIcIeNL8A4OymbB0XcqOSD07HMB/6fp2sp8Z/RC
	 KltmVfNUWHLE2wqbo9kZzDA/FkDfzCeum91XCbHhbhpY7eQV3/SrRIxHchMaEnMAjE
	 9am+hD/MDVUBgnXDkJAN8ZXmwbqyFXUtzp3jSFliP28doYcq7eeatgVouUOgobdsw3
	 xI2Onj405khDA==
Message-ID: <sashiko-outbox-280010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/25] tpm-buf: Remove buf->handles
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
In-Reply-To: <20261220011037.1461168-20-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-20-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 01:30:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: tpm_buf_append_auth() does not validate offset against
  buffer length
--

commit 32dec3347879b1a1c33361a20dd919c0219df028
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm-buf: Remove buf->handles

This commit removes the cached handle count from struct tpm_buf and
instead derives TPM2 command handle counts from chip->cc_attrs_tbl via a
new tpm2_cmd_handles() helper.

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index 0ccf7bb7497c9..5c73ba4f0d62e 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> @@ -282,9 +282,21 @@ void tpm_buf_append_auth(struct tpm_chip *chip, u8 *=
passphrase,
>  			 int passphrase_len)
>  {
>  	struct tpm_buf *buf =3D tpm_chip_buf(chip);
> -	/* offset tells us where the sessions area begins */
> -	int offset =3D buf->handles * 4 + TPM_HEADER_SIZE;
> +	const struct tpm_header *head =3D (const void *)buf->data;
> +	u32 cc =3D be32_to_cpu(head->ordinal);
>  	u32 len =3D 9 + passphrase_len;
> +	size_t offset;
> +	int i;
> +
> +	i =3D tpm2_find_cc(chip, cc);
> +	if (i < 0) {
> +		dev_err(&chip->dev, "command 0x%08x not found\n", cc);
> +		buf->flags |=3D TPM_BUF_INVALID;
> +		return;
> +	}
> +
> +	/* The sessions area begins after the command handles. */
> +	offset =3D TPM_HEADER_SIZE + sizeof(u32) * tpm2_cmd_handles(chip->cc_at=
trs_tbl[i]);
> =20
>  	if (tpm_buf_length(buf) !=3D offset) {
>  		/* not the first session so update the existing length */

[Severity: Low]
Can this corrupt buf->data if chip->cc_attrs_tbl[i] disagrees with the
handles appended to buf?

Previously offset came from buf->handles, so tpm_buf_length(buf) !=3D offset
implied a prior session header existed at buf->data[offset].  With offset
now coming from the TPM-supplied cc_attrs_tbl, a non-conforming TPM can
cause this to overwrite a handle or update past buf->length.

Validating offset + sizeof(u32) <=3D tpm_buf_length(buf) and the existing
session length against tpm_buf_length(buf), as tpm_buf_append_hmac_session()
does, and setting TPM_BUF_INVALID on mismatch would catch this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D19
