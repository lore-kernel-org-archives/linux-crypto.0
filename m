Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730045;
	b=08Xda/TbeKwLiTETu784VqI/oW9JQJe6nqzNXMNrNy0jL9Q9B1OEqC6jYz6exEjnfe6W
	 a7pRA/DDHNri7xAAazT8+FkOd0dios/5jXykknlJus6ParBelIfA0dyu4PlAQTIN7XCnx
	 C/+803kJaFUcsD6AuAnSxrkkgVi69ZQO/4XA3LCjvStdWCOw2IvP+r4RM3gjt4jAsj/KI
	 U4GcK78gXXrsa4Y8G627t/xZVrEcA3OE8dehVW3ELO+GCxUfsS85oqyJetwPkMlj7QZ0e
	 Dc0d+E4FaW7kd+vl0UngVxBw3uxnKgIaPFfYuhweggpZcM4ShQYnDhQ08wNqwBFghpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ABQVZkiQ4/qHbiwlPIkgu49VlaFPP80yfLcV//7bNy4=;
	b=RefP4Flt9J9hF/bxsQVHJ6OvNTMXjlTAd+x0odDbxcbLT7RtDziyYSpGchIoirrfq6KN
	 6QjFAFFRJ0X/1QxNXL+9L/SsjJV5hP4Xvw2DqBCbhS8PTRUbSGyEMStWdgvV291/Ko78e
	 7BP98TDKKUqDWukIvToBAkX9iHY7zza4VvZDc00jdsDLqBZKgvk1AfEonxkJrjtFzBN9q
	 fKlVbLzo0SkCiXlJHGWTANaElJ+D65S/g9FW+VEdAWZdwF5RN1H9SL84XTj3sukrzT3ID
	 BivOFKnF626jxt+Vj0sNS3jntQ85NdydIqC3Rc342G7fhXyMT/+yiH0k5npluYicRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn99PdHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D51606A333;
	Sun, 20 Dec 2026 01:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn99PdHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE4F1F000D9;
	Sun, 20 Dec 2026 01:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730045;
	bh=ABQVZkiQ4/qHbiwlPIkgu49VlaFPP80yfLcV//7bNy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bn99PdHnTdVBxaiWL3iwC3i24a9Eava26ymvEU6xqkSS6GUlEGyNReyiEhbbdOJ1b
	 WQxEK+kfSj4MRAmTRqUO47697qcpllkOy4HLDiErdnNuck04Tt6v2twluLvPZei2gb
	 xNKec/yiJ33IK942D2kZ490+Y9gpUlHuc0sCMRYL+Pe38HbcQdQYSxNEzy+qO+FC+8
	 XrwsfFx07RAdFoVRdTQMXQrCKYB74MWtKZI6Q9urjzzZDzTn5bdvr6thRPf6gnFDye
	 u1lXnwjWcaMVbzJUobg1XnEuX/wTBy+RXrewGB+Qc35SRPXKGMdTuLcYGfh9zH+48s
	 rqbwLR9CDX1cA==
Message-ID: <sashiko-outbox-280006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/25] tpm: Reuse a per-chip command buffer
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
In-Reply-To: <20261220011037.1461168-16-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-16-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 01:27:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tpm: shifting tpm_buf.data offset from 6 to 4 causes
  unaligned 32-bit accesses
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [Critical] KEYS: trusted: sensitive stack data leak in tpm_seal() [1]
--

commit 3267c477a98b05198535be4b41debc76e427a596
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm: Reuse a per-chip command buffer

This commit embeds a single struct tpm_buf directly in struct tpm_chip,
protected by chip->tpm_mutex and wiped in tpm_put_ops(), to avoid per-comma=
nd
allocations. It also drops the capacity field from struct tpm_buf and updat=
es
TPM core, driver, and trusted-keys callers to use the per-chip buffer.

[ ... ]

> diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
> index f8c105d8b8bf0..459c0bc4b34d4 100644
> --- a/include/linux/tpm_buf.h
> +++ b/include/linux/tpm_buf.h

[ ... ]

> @@ -39,16 +41,15 @@ struct tpm_buf {
>  	u8 flags;
>  	u8 handles;
>  	u16 length;
> -	u16 capacity;
> -	u8 data[];
> +	u8 data[TPM_BUFSIZE - 2 * sizeof(u8) - sizeof(u16)];
>  };

[Severity: Medium]
Does removing capacity introduce unaligned 32-bit accesses on buf->data?

Previously, buf->data started at offset 6 inside kzalloc'd memory, so
offsets 2, 6, 10 (TPM_HEADER_SIZE), and 14 (TPM_HEADER_SIZE + 4) were
4-byte aligned.  With capacity removed and struct tpm_buf embedded after
tpm_mutex in struct tpm_chip, buf->data starts at a 4-byte boundary and
those offsets are now only 2-byte aligned.

Callers such as tpm1_getcap() (dereferencing cap_t * at offset 14),
tpm2_load_context() and tpm2_load_cmd() (be32_to_cpup() at offset 10),
trusted_tpm1.c (LOAD32()/LOAD32N()), and tpm_crb_recv_no_chunks() /
tpm_cr50_i2c_tis_recv() (be32_to_cpup() at offset 2) still assume 4-byte
alignment.  On strict-alignment architectures this causes alignment
faults, and under CONFIG_UBSAN_ALIGNMENT it triggers UBSAN warnings.

Switching those sites to get_unaligned_be32()/memcpy() or keeping 2 bytes
of padding before data would avoid the regression.

[ ... ]

> diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/tr=
usted-keys/trusted_tpm1.c
> index 3b7af11d30c42..4c36a189d28cc 100644
> --- a/security/keys/trusted-keys/trusted_tpm1.c
> +++ b/security/keys/trusted-keys/trusted_tpm1.c

[ ... ]

> @@ -531,6 +526,8 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keyt=
ype,
>  		memcpy(blob, tb->data + TPM_DATA_OFFSET, storedsize);
>  		*bloblen =3D storedsize;
>  	}
> +out_put:
> +	tpm_put_ops(chip);
>  out:
>  	kfree_sensitive(td);
>  	return ret;

[Severity: Critical]
This problem wasn't introduced by this patch, but does tpm_seal() leave
the OSAP session secret in stack memory [1]?

tpm_seal() populates struct osapsess sess on the stack via osap(),
including sess.secret, and scrubs td with kfree_sensitive(td) on exit
without calling memzero_explicit(&sess, sizeof(sess)).  That leaves the
TPM authorization secret intact on the kernel stack after returning.

[1] https://sashiko.dev/#/bug/linux-a5e41212-37f7-405a-91bd-0fbd2cd2caf9

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D15
