Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735293;
	b=5onRx3TQgqSCM1ZNEw7mL/mJQOksYwIMKB5oq+hG+hGNksr/XlnbJkAHS9feKSZ8afwA
	 v/tzOfVhRQzIbGsXCfrJ2D9FMGk+ZxWduGaBUvibNHS0di0E3f8LW7fFIAl4mZKqzW/xU
	 phDXX3Dp2/Jdp1KYWC3i4338kNd2K1Cch6/F8YTtVrobFbbL4Iicg1abnYnhu32dhZBxy
	 rcffYZcvqPCRRyWNcjmS/9sBvE8q4KuurQPDGSO0EFYihxkGDsXJKr/c8fTsvRrtNfNmy
	 UpEJmqLGz57lLqd6PXDAK+QkXu9bKc8zRGKHQieBsOqtG0OCAgvJQaKyIYroLHyo2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q33wi1Lc7D7YIb8HID0tK82ZP71EAajd3h+SJX9LbfI=;
	b=G1AMrDj4aFQ4gJzrMxZkIr8Hti4osNjMZyTcmgymdJJ3HEqMEM5BSGkpbUDsORxRKuU8
	 tSDwahgLO94ov7bNg987MP2xIilQpJR2V4/CpNNPd0XTSP/4XvrZgfeoI/wd2gQxaX7qQ
	 CglUb4e0pE6PhTAgn8HQ5BZI87/NoHYmEnERGM+CqiFSCznpIKbzDUE91B55Tb8qryUEn
	 qWSqC5hO9Q1VGr+wqscFdeCT8jS4/uqIZTTsLZYJ7Bfiz/6+lHGZxLPjPQtkc8xmMC+kn
	 tZrbkTXwnlEsSIG62fzPmhZSJznPKJJS2tJbbrJw6IpX8nDsLHSsE0maSvmb5fNyDzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUNtPdaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75E0606A31A;
	Sun, 20 Dec 2026 02:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUNtPdaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7611F000D9;
	Sun, 20 Dec 2026 02:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797735293;
	bh=Q33wi1Lc7D7YIb8HID0tK82ZP71EAajd3h+SJX9LbfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mUNtPdaTQU5WwlbnAScda/LX6UZX2XV4a9Q2qwS0A5rUQhU//m70eLbqito2Lwkjz
	 +demKkoeMIieGxJDTPfN3smpac675otjwntORhaLdVYzpbgRMcKBZT4VKrAAZcm5lE
	 fbGS9PT0ADnWPBF+YJoUPCoMUhCqaglUv/D8BFhpYwGZTN6OyTAyX/KzJLD7gzTEw0
	 M/uM+PiJx3nI3PXQrYt0KsCLtLgtQx21eaZ1rGpQJZTiG+6Xx0HKJ8pKYQML7sd22h
	 JBkGvWoGu5zbCUU27u/O4ULK+bgLFekdXKzl20Oq4VAwkm7KiRZtJUvfqWBDFUI7U+
	 tXTYTdKpR+i/Q==
Message-ID: <sashiko-outbox-280057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/25] tpm2-sessions: Resolve handle names before
 building commands
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ard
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
In-Reply-To: <20261220023749.2382873-15-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-15-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 02:54:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: tpm2_read_public() declaration lacks CONFIG_TCG_TPM2_HMAC
  guard
--

commit f1bed4e7ad52a41c28b4b695a40bfcc54cc4a780
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm2-sessions: Resolve handle names before building commands

This commit exports tpm2_read_public() and updates callers to resolve TPM
handle names before constructing commands rather than inside
tpm_buf_append_name().

> diff --git a/include/linux/tpm.h b/include/linux/tpm.h
> index f1a3dbf0f347a..e90d8d61789da 100644
> --- a/include/linux/tpm.h
> +++ b/include/linux/tpm.h

[ ... ]

> @@ -345,4 +346,6 @@ static inline int tpm_buf_check_hmac_response(struct =
tpm_chip *chip,
>  }
>  #endif	/* CONFIG_TCG_TPM2_HMAC */
> =20
> +int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
> +
>  #endif

[Severity: Low]
Should tpm2_read_public() be declared inside the CONFIG_TCG_TPM2_HMAC
block with a matching static inline stub?

In drivers/char/tpm/tpm2-sessions.c, tpm2_read_public() is only defined
and exported when CONFIG_TCG_TPM2_HMAC is enabled.  Because this
declaration sits outside both CONFIG_TCG_TPM2_HMAC and CONFIG_TCG_TPM,
any unguarded caller will fail to link when CONFIG_TCG_TPM2_HMAC=3Dn.

Moving the declaration under CONFIG_TCG_TPM2_HMAC with an inline stub
(like the sibling session helpers above it) would match the definition
and remove the need for repeated IS_ENABLED(CONFIG_TCG_TPM2_HMAC) checks
in trusted_tpm2.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220023749.2382=
873-1-jarkko@kernel.org?part=3D14
