Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526036;
	b=YwTIowlhUiYP+trwetDfXZOOmThwsDD+gdvj5bFlhqHYgLwGtFr9mwyVBSVYnMp3WegQ
	 2l1XQylqXRbZu4C0844BG1konnLdLUsmrtsr59AxAc3VtF/NwYnm7dUjmyEYPewYbCz7D
	 2cRmfqyPLL3sg0U/rkz7cCj7tS4KhXMr0tt2ShnuA8DFweIaDq6rtDakeelo0PD8SAJ8+
	 YfibQep+1UWkZdcv7e4F/Jhh6nsCSNwaI7vU6gYWuJhnJbj3RnMkf8dCOSrnNFSVZ2EK9
	 M1AqKd0tMSeQt9URnWrqYh5b5nBAtNqo4kpQaZJiTkEjs6E2mUjT5zZU3sV4/XB7dAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526036;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h67PGltCOf/FzINVGKaJa1+6YFJdmCjUQkG0CRaupUQ=;
	b=N7eMVGL82YofDFMPDhRZj71FyY5FWTVcN//MkKCc3VwDjAUJBD5pNNtbZNrnTLm0Dvkc
	 cVrPfAFaUg/CCRlyySkEvOx6FCxoXvccm+zJkzjOp5dHwI09Tyf2UAoLP4KNaSCZt29QB
	 w3zQv4lM6EbpdONNnAslpGieWyUmVloNvuiAO/O0W/t/osp/gJR2vc38mdEKc27ijWW+W
	 Ck8vAwLlKiFwpA99htarqflIlihgnNYFzddMXWXQDtG77rPcfwvrAAz4+pn+IbJ2LLpEX
	 igQV/V4DYI6r00C/Zfqy5q0xNrdjfZwLzIjm9KhoMSdLJVMUX2xNncZJvqCv4uxGjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+jQpZUd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E1706606A31D;
	Thu, 17 Dec 2026 16:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+jQpZUd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C05181F000D9;
	Thu, 17 Dec 2026 16:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526035;
	bh=h67PGltCOf/FzINVGKaJa1+6YFJdmCjUQkG0CRaupUQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b+jQpZUddrqn30H1/w9AZSRRW8Upy6/3EFocRTx0RNWyuibCsDumGrHwgKQanptuo
	 2iMdkXK6fU0ogITGPQKmhucL0gK6ecGPSxTCcGYP7VbGY2LrZuo5lvSdvjA7Hfv+Cu
	 5SyB66tryTyrQKtk4FRvKDdiB84VrzMUnaJPU7b1CxEK8ZuDL/PSR3oU7bbPR3eBul
	 NPmcXx/qwdVEBI1j9IK8fpFjAHwUineHQgV23WplB2KTz5pONbKg94CLvY3bAiOP3w
	 zIgC5+qQCkkpznOLJ1XFHRzsobFy6NnG2O2SHQyE017yesF8qwp1P0/5E//z38kayr
	 3Jpt7Grn/6++A==
Date: Thu, 17 Dec 2026 18:47:11 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: jarkko.sakkinen@opinsys.fi, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org, a.fatoum@pengutronix.de,
	ardb@kernel.org, david@sigma-star.at, dhowells@redhat.com,
	dmitry.kasatkin@gmail.com, ebiggers@kernel.org,
	eric.snowberg@oracle.com, gustavoars@kernel.org, hare@kernel.org,
	James.Bottomley@hansenpartnership.com, jmorris@namei.org,
	Jason@zx2c4.com, jgg@ziepe.ca, corbet@lwn.net, kees@kernel.org,
	zohar@linux.ibm.com, paul@paul-moore.com, kernel@pengutronix.de,
	peterhuewe@gmx.de, rdunlap@infradead.org, roberto.sassu@huawei.com,
	serge@hallyn.com, skhan@linuxfoundation.org,
	upstream+dcp@sigma-star.at, sumit.garg@kernel.org
Subject: Re: [PATCH v5 37/37] selftests: trusted-keys: Exercise TPMKey
 policies and key recovery
Message-ID: <ayQSDzqPPEf38i9Q@kernel.org>
References: <20261217000802.3450604-38-jarkko@kernel.org>
 <20261217074342.237968-1-jarkko@kernel.org>
 <ayOS3wBg816YgUDh@kernel.org>
 <ayOh0N0rA4LCcEUx@kernel.org>
 <ayP_88KSPe21y09f@kernel.org>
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
In-Reply-To: <ayP_88KSPe21y09f@kernel.org>

On Thu, Dec 17, 2026 at 05:30:00PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 10:48:20AM +0200, Jarkko Sakkinen wrote:
> > On Thu, Dec 17, 2026 at 09:44:34AM +0200, Jarkko Sakkinen wrote:
> > > On Thu, Dec 17, 2026 at 09:43:42AM +0200, Jarkko Sakkinen wrote:
> > > > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > > > 
> > > > The TPM2 selftests do not exercise TPMKey policies through trusted keys.
> > > > Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
> > > > Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.
> > > > 
> > > > Use tpm2sh from Bash to build the policies and load the keys. Skip the
> > > > tests if tpm2sh 1.4.6 or newer is unavailable.
> > > > 
> > > > For modular trusted keys, also test recovery after reloading trusted.ko
> > > > and rebinding the TPM driver. Run these tests before dm-crypt pins
> > > > trusted.ko and look up the default TPM again after a rebind.
> > > > 
> > > > Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
> > > > Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
> > > > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > > 
> > > This makes so much more sense.
> > 
> > Additional test [1].
> > 
> > serial_lookup()
> > {
> >        local key blob result
> > 
> >        key=$(add sealed "$seal")
> >        blob=$(keyctl pipe "$key")
> >        unlink "$key"
> >        blob=$(with_policy "$blob" "$policy")
> >        key=$(load_policy "serial-$$-$RANDOM" "$blob")
> >        ring_contains "$key"
> > 
> >        keyctl setperm "$key" 0x0a000000
> >        result=$(keyctl pipe "$key")
> >        [[ $result == *"$policy"* ]]
> >        if result=$(keyctl session - keyctl pipe "$key" 2>&1) ||
> >           [[ $result != *'keyctl_read_alloc: Permission denied' ]]; then
> >                echo 'Expected the other session to be denied access'
> >                return 1
> >        fi
> >        unlink "$key"
> > }
> 
> I'll post a new version because supporting signed policies via policy
> subcommand was not a great idea.
> 
> Thus signed_policy() bash function was still a mess, and my first trial
> for tpm2sh signed policies does not work in use.
> 
> I'll upgrade tpm2sh and then the patch set.

I'll do a new patch set version once I'll release tpm2h v1.5.

tpm2sh v1.5 has better signed policy definition and also Windows support
as someone contributed that to the project but it only lacks cli wiring,
which I'm adding.

Release pages will also contain prebuilt x64/arm64 Win32 executables.

Br, Jarkko
