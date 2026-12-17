Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474924;
	b=wyaxNI6j5QBYIcsza3z/FscNbaEzGIbswGKt+5yWh5z8bfkNkZa8jP+oB8Rc+weucixZ
	 el+e2xpmuZDhU1eM/0P5pH5GKoTWkxXSbIZyept13LLAGBDliyUhEGNa/JrnoQvDx+07L
	 lcGm2IU7ghVC8v0Yjnmws6gZiluhtWHhPxBc4nYvwBnoUTPiQpiIjzPleUfGPIzQkY9Yg
	 AOqNxYGpRmzyHBSK+hfe+h64lY9I83xrBeOcN7Typ81A7fZoOlpvkz9rhfMWWbwi2jQgc
	 b7cBP9QHufEcIbohGdw4ihaZVbBqGuMMp9vvX8IU6EphfxPP3P1DcRMQvp1TWVm9iSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DL22jCWACUFlpODT7IcDaxsMblkfAzhqnwmDfQ7aaH4=;
	b=4BceYzSuv3FkxN1XkQ+cWucXbSCe5cYol9W+eag4NmjCB9EACImc9qqCCLXApsXgf4ST
	 bpjuZBlOO3iNuyvrH4SDdIEnPRHhtWzyWDFsoGVs8zYyAbhrTq2e4f7eE2s0aotN68JDt
	 F9UUEBa7aJ7un6EkSpcCktCGEOfEmm4gH7RuBEheer3TT/ehs9m+uDBPpV4g+emTjQ+v7
	 xHI9k8PYewD09Jy2Thh0dIxZ7pV7+r8cZYKqwP+5+mXYhJNBsPbMtLrUekPs0s1dfDQGY
	 IUliSA8av6vwg3q95czX+CDPAXBqr3fbVlDvcfA+xEIsuBH4taRYVefi0nmPDHx9Lew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfuFm9lS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A78B6606A31D;
	Thu, 17 Dec 2026 02:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfuFm9lS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 93ECD1F00936;
	Thu, 17 Dec 2026 02:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474924;
	bh=DL22jCWACUFlpODT7IcDaxsMblkfAzhqnwmDfQ7aaH4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WfuFm9lSDeh5MbWnr32iJdAgbiUHdOXzgc4gKBeT7XpsE5emJ7NNsohxllrXFl4Cm
	 nZjlo44OMLF/NrT1UATILvt4NDYIkrYmsNSizSIlEZAuRUi+z1gggt5CVsmZKDzURa
	 53UqUjfyUxhvflC4JmLhflOkpdNOw+T+l70QOUICrTdQCl3bz0KjHPRvV2Tl3w6yG8
	 kyc6v/H02R1l2U3vq/nlQdcUCanakOEsHUTBF0dDk8OorY0IZvXX2TlyPBSHVRzlOg
	 yjrpyBnYqPkzXZ76QcxaR1w9ISR5PR4ewrCJShQkwBQN48WsfAf504nltMxwvlg2SE
	 ZhooHTFk1h3oA==
Date: Thu, 17 Dec 2026 04:35:20 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v4 00/37] KEYS: trusted: Embedded TPMKey policy
Message-ID: <ayNKaKN2S9v_cIuB@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
 <ayMvbE7SJDrROwfy@kernel.org>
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
In-Reply-To: <ayMvbE7SJDrROwfy@kernel.org>

On Thu, Dec 17, 2026 at 02:40:16AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 02:07:25AM +0200, Jarkko Sakkinen wrote:
> > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > OVERVIEW
> > ========
> > 
> > To unlock a disk with a PCR-bound trusted key, the initramfs currently
> > sets up a TPM policy session and passes its handle to the kernel with
> > policyhandle=. This series lets the initramfs load a TPMKey file [1]
> > containing both the sealed disk key and the policy commands. The kernel
> > checks the policy digest against authPolicy in the object's public
> > area and replays the commands in its own session.
> > 
> > My goal is to help standardize TPMKey. I deliberately implemented a
> > broad subset of the draft, including hierarchy parents, four hash
> > algorithms and both fixed and signed policies. Loading files produced by
> > independent implementations gives us a way to find ambiguities in the
> > draft before we commit to a common format.
> > 
> > POLICY ENCODING
> > ===============
> > 
> > Section 4.1.2 of the draft [1] defines commandPolicy as a "fully
> > marshalled, TPM ordered, command body". For PolicyPCR the order on the
> > wire differs from the order used to calculate the policy digest:
> > 
> >     TPM command:    size || pcrDigest || pcrs
> >     Policy hash:    pcrs || pcrDigest
> > 
> > I chose policy hash order for commandPolicy to match Ken Goldman's
> > tsspolicymaker in ibmtss [2] and files written by openssl_tpm2_engine
> > [3]. This lets the kernel hash the PCR selection and digest as stored.
> > 
> > For PolicyCounterTimer, tsspolicymaker hashes operandB || offset ||
> > operation and uses that hash to extend the policy digest. The kernel
> > reads those three fields from commandPolicy and adds the size prefix
> > for operandB when it sends the command to the TPM.
> > 
> > I propose documenting these two exceptions in section 4.2 of the draft.
> > 
> > EXAMPLES
> > ========
> > 
> > The examples use tpm2sh 1.4.6 [4] and an empty owner authorization. The
> > parent handle 40000001 tells tpm2sh and the kernel to create the same
> > TCG H-2 storage primary under the owner hierarchy. The kernel requires
> > CAP_SYS_ADMIN for this.
> > 
> > 1. Unlock a disk from the initramfs
> > 
> > Take a plain dm-crypt volume on /dev/vdc with a 64-byte AES-XTS key
> > backed up offline as volume.key. On a system using systemd-stub, PCR 7
> > measures the Secure Boot policy and PCR 11 covers the unified kernel
> > image and boot phases. Seal the key at the point in the initramfs
> > where the disk will be unlocked:
> > 
> >     tpm2sh seal 40000001 sha256 -I volume.key \
> >         --policy 'pcr(sha256:7,11)' -O volume.pem
> > 
> > On subsequent boots, load volume.pem and refer to the trusted key by
> > name in the dm-crypt table:
> > 
> >     id=$(tpm2sh load --kernel volume -I volume.pem 40000001)
> >     sectors=$(blockdev --getsz /dev/vdc)
> >     dmsetup create data --table \
> >         "0 $sectors crypt aes-xts-plain64 :64:trusted:volume 0 /dev/vdc 0"
> >     keyctl unlink "$id" @u
> > 
> > dm-crypt copies the key when it loads the table, so /dev/mapper/data
> > remains usable after the initramfs unlinks the key.
> > 
> > 2. Allow a recovery image to unlock the same disk
> > 
> > Boot the recovery image and save the digest of PCRs 7 and 11 at the
> > disk unlock step. Carry recovery.sum back to the normal image on
> > trusted media:
> > 
> >     bank=/sys/class/tpm/tpm0/pcr-sha256
> >     cat "$bank/7" "$bank/11" | xxd -r -p | sha384sum > recovery.sum
> > 
> > Back in the normal image, seal the same volume key once for both boot
> > paths. The first branch uses the current PCR values. The second uses
> > the SHA-384 digest of the two saved SHA-256 PCR values:
> > 
> >     recovery=$(cut -d ' ' -f1 recovery.sum)
> >     tpm2sh seal 40000001 sha384 -I volume.key \
> >         --policy "pcr(sha256:7,11) or pcr(sha256:7,11:$recovery)" \
> >         -O dual.pem
> > 
> > In both images, load dual.pem instead of volume.pem in example 1:
> > 
> >     id=$(tpm2sh load --kernel volume -I dual.pem 40000001)
> > 
> > On a recovery boot PCR 11 differs, so the first PolicyPCR fails. The
> > kernel issues PolicyRestart and checks the recovery measurements. Both
> > images use the same volume key and dm-crypt table.
> > 
> > 3. Protect the EVM key across boots
> > 
> > EVM needs the same HMAC key on each boot to verify file metadata.
> > Seal a master key to the boot measurements and use it to wrap the
> > kernel-generated EVM key:
> > 
> >     head -c 32 /dev/urandom | tpm2sh seal 40000001 sha256 \
> >         --policy 'pcr(sha256:7,11)' -O master.pem
> >     tpm2sh load --kernel master -I master.pem 40000001
> >     evm=$(keyctl add encrypted evm-key 'new trusted:master 32' @u)
> >     keyctl pipe "$evm" > evm.blob
> > 
> > On subsequent boots, restore the two keys before enabling EVM:
> > 
> >     tpm2sh load --kernel master -I master.pem 40000001
> >     keyctl add encrypted evm-key "load $(cat evm.blob)" @u
> > 
> > 4. Approve a new OS image without resealing the disk keys
> > 
> > A school issues laptops before it knows the PCR values for next term's
> > OS image. Unlike the recovery image in example 2, the new image cannot
> > be included in a PolicyOR at provisioning time.
> > 
> > Seal each laptop's volume key to the school's signing key and a common
> > policyRef. For each new image, sign the PCR policy digest followed by
> > policyRef. Laptops with the same measurements can use the same signature
> > although they have different volume keys.
> > 
> > During the rollout, keep both approvals in each laptop's TPMKey file:
> > 
> >     policy:        PolicyAuthorize (key, ref, TPM_ALG_NULL)
> >     authPolicy[0]: PolicyPCR (image A), PolicyAuthorize (key, ref, sigA)
> >     authPolicy[1]: PolicyPCR (image B), PolicyAuthorize (key, ref, sigB)
> > 
> > Only the list of approvals changes. Both images unlock the same sealed
> > key with the tpm2sh load command from example 2 and the dmsetup table from
> > example 1. Removing the old entry does not revoke its signature.
> > 
> > THE FIRST REVIEW
> > ================
> > 
> > James Bottomley included policy support in his 2019 ASN.1 work and
> > posted a sealed key series in 2024 [5]. I started from James Prestwood's
> > asymmetric TPM key series [6] and used tpm2-tpmkey and
> > tpm2-policy-language [4] as references for the decoder and compiler.
> > 
> > James Bottomley pointed out that the policy session must use the
> > object's name algorithm. In the recovery example v1 would have used
> > SHA-256 where the TPM expects SHA-384. James contributed the hash and
> > HMAC helpers and the changes to KDFa and policy sessions. Following
> > review by Eric Biggers and Jason Gunthorpe, the helpers use the crypto
> > library in a shared TCG header to avoid a dependency on tpm.ko.
> > 
> > BREAKDOWN
> > =========
> > 
> > The trusted-keys selftest accounts for just over a third of the added
> > lines. The TPM driver changes also benefit callers that do not use
> > policies. Reusing an 8 KiB command buffer per chip saves an allocation
> > per command. In particular, TPM2_Shutdown and TPM2_FlushContext no
> > longer depend on a fresh allocation.
> > 
> >   01-03  Validate key attributes and primaries. Fix the unseal session tag.
> >   04-08  Reduce TPM space copies and reuse the per-chip command buffer.
> >   09-16  Separate HMACs from bus encryption and validate TPM responses.
> >   17-19  Share TCG algorithm identifiers and hash helpers.
> >   20-25  Create hierarchy primaries. Use the object's name algorithm for
> >          policy sessions.
> >   26-31  Decode, verify and replay embedded policies. Size key payloads
> >          and quota charges to the blob.
> >   32-33  Support PolicyOR and PolicyAuthorize alternatives.
> >   34-36  Document the TPMKey format and policy commands.
> >   37     Exercise key provisioning and recovery through trusted keys.
> > 
> > REFERENCES
> > ==========
> > 
> > [1] ASN.1 Specification for TPM 2.0 Key Files, sections 3.1.8, 4.1.2 and 5
> >     https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.1.2
> > [2] IBM TSS policy maker
> >     https://github.com/kgoldman/ibmtss/blob/master/utils/policymaker.c
> > [3] James Bottomley on policy hash order
> >     https://lore.kernel.org/all/c63f807675e92ee291b9b4eff7f47658b24db654.camel@HansenPartnership.com/
> > [4] tpm2-library and tpm2sh
> >     https://github.com/puavo-org/tpm2-library
> > [5] James Bottomley's sealed key series
> >     https://lore.kernel.org/all/20240524130459.21510-1-James.Bottomley@HansenPartnership.com/
> > [6] James Prestwood's asymmetric key series
> >     https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/
> > 
> > CHANGES
> > =======
> > 
> > v4:
> > - Accept only policy hash order for PolicyPCR: the PCR selection followed
> >   by the digest without a size prefix. Use TPM wire order only on replay.
> > - Accept empty policy and authPolicy sequences in TPMKey files.
> > - Skip signed branches whose PolicyCommandCode rules out TPM2_Unseal so
> >   that a later branch can authorize the operation.
> > - Serialize the ST33ZP24 resume self-test with other users of the per-chip
> >   buffer. Propagate TPM errors from tpm2_init_bank_info().
> > - Add the missing Fixes tag for the response session attribute check.
> >   Use struct_size_t() for trusted key quota accounting.
> > - Add regression tests for empty policy sequences and a signed
> >   TPM2_Duplicate branch preceding TPM2_Unseal in a SHA-384 policy.
> > - Probe module support at run time, handle TPM renumbering on rebind and
> >   retry removal of busy dm-crypt mappings. Check for OpenSSL 3 using the
> >   target headers and skip tests with missing prerequisites.
> > 
> > v3:
> > - Adapt PolicyAuthorize from James Bottomley's sealed key series [5].
> >   Compute approved digests before taking the TPM and load the signer once
> >   across retries. Allocate signer state only for signed policies.
> > - Put PolicyOR or PolicyAuthorize first and run the common commands after
> >   a branch succeeds. Drop nested PolicyOR and reject PolicyPassword in
> >   embedded policies. External sessions still work with policyhandle=.
> > - Reuse the TPM command buffer and copy only modified TPM space data.
> >   Size trusted key payloads to avoid charging every key for a 2 KiB blob.
> > - Add a trusted-keys selftest covering policy replay, dm-crypt and EVM
> >   recovery, module reload and TPM driver rebinding.
> > 
> > v2:
> > - Use the object's name algorithm for policy verification and replay
> >   (SHA-1, SHA-256, SHA-384 or SHA-512). Handle partial KDFa blocks.
> > - Split the HMAC changes out of the policy session patch. Keep salting
> >   and parameter encryption conditional on CONFIG_TCG_TPM2_HMAC.
> > - Follow the policy digest order for PolicyPCR and PolicyCounterTimer.
> > - Support nested PolicyOR branches with PolicyRestart. Raise the limits
> >   to 24 commands and 2048 bytes to fit eight SHA-512 PCR branches.
> > - Decode and verify the blob before acquiring the TPM. Check the primary
> >   name, response session attributes and unseal parameter size.
> > - Split up the preparatory changes and expand the TPMKey documentation.
> > 
> > VERSIONS
> > ========
> > 
> > [v1] https://lore.kernel.org/r/20261207163555.1045690-1-jarkko@kernel.org
> > [v2] https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org
> > [v3] https://lore.kernel.org/r/20261216210111.2704474-1-jarkko@kernel.org
> > 
> > Cc: Jarkko Sakkinen <jarkko@kernel.org>
> > Cc: linux-crypto@vger.kernel.org
> > Cc: linux-doc@vger.kernel.org
> > Cc: linux-hardening@vger.kernel.org
> > Cc: linux-integrity@vger.kernel.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: linux-kselftest@vger.kernel.org
> > Cc: linux-security-module@vger.kernel.org
> > Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
> > Cc: Ard Biesheuvel <ardb@kernel.org>
> > Cc: David Gstir <david@sigma-star.at>
> > Cc: David Howells <dhowells@redhat.com>
> > Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
> > Cc: Eric Biggers <ebiggers@kernel.org>
> > Cc: Eric Snowberg <eric.snowberg@oracle.com>
> > Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>
> > Cc: Hannes Reinecke <hare@kernel.org>
> > Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
> > Cc: James Morris <jmorris@namei.org>
> > Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Jonathan Corbet <corbet@lwn.net>
> > Cc: Kees Cook <kees@kernel.org>
> > Cc: Mimi Zohar <zohar@linux.ibm.com>
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
> > Cc: Peter Huewe <peterhuewe@gmx.de>
> > Cc: Randy Dunlap <rdunlap@infradead.org>
> > Cc: Roberto Sassu <roberto.sassu@huawei.com>
> > Cc: "Serge E. Hallyn" <serge@hallyn.com>
> > Cc: Shuah Khan <skhan@linuxfoundation.org>
> > Cc: sigma star Kernel Team <upstream+dcp@sigma-star.at>
> > Cc: Sumit Garg <sumit.garg@kernel.org>
> > 
> > James Bottomley (3):
> >   tcg: Add hash and HMAC helpers for TCG algorithm identifiers
> >   tpm2-sessions: Handle partial output blocks in tpm2_kdfa()
> >   tpm2-sessions: Use the session hash for command and response HMACs
> > 
> > Jarkko Sakkinen (34):
> >   KEYS: trusted: Validate public_len before reading key attributes
> >   tpm: Validate the primary before returning its handle
> >   KEYS: trusted: Always use TPM2_ST_SESSIONS for TPM2_Unseal
> >   tpm: Look up command attributes once per TPM space command
> >   tpm: Copy only modified data in tpm2_save_space()
> >   KEYS: trusted: Inline tpm2_buf_append_auth()
> >   tpm2-sessions: Resolve handle names before building commands
> >   tpm: Reuse a per-chip command buffer
> >   tpm2-sessions: Drop TPM2_NAME_SIZE
> >   tpm2-sessions: Decouple session HMACs from bus encryption
> >   tpm: Handle session HMACs in tpm_transmit_cmd()
> >   tpm-buf: Make tpm_buf_read*() fallible
> >   KEYS: trusted: Allow TPM2 blobauth up to the largest name digest
> >   KEYS: trusted: Accept short TPMKey unseal payloads
> >   tpm2-sessions: Reject mismatched response session attributes
> >   KEYS: trusted: Validate the TPM2_Unseal response parameter area
> >   tcg: Move algorithm identifiers to linux/tcg.h
> >   MAINTAINERS: Add an entry for the TCG headers
> >   tpm: Use a static parameter body in tpm2_create_primary()
> >   tpm: Export tpm2_create_primary()
> >   tpm: Allow persistent hierarchies in tpm2_create_primary()
> >   tpm2-sessions: Add policy sessions using the object name algorithm
> >   KEYS: trusted: Recognize optional TPMKey fields
> >   KEYS: trusted: Resolve TPMKey hierarchy parents
> >   KEYS: trusted: Verify embedded TPMKey policies
> >   KEYS: trusted: Decode TPMKey blobs before taking TPM operations
> >   KEYS: trusted: Replay embedded TPMKey policies on unseal
> >   KEYS: trusted: Size payloads for larger TPMKey policies
> >   KEYS: trusted: Support TPMKey PolicyOR branches
> >   KEYS: trusted: Support signed TPMKey policies with PolicyAuthorize
> >   docs: trusted-encrypted: Correct the TPMKey field descriptions
> >   docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
> >   docs: trusted-encrypted: Describe embedded TPMKey policies
> >   selftests: trusted-keys: Exercise TPMKey policies and key recovery
> > 
> >  .../security/keys/trusted-encrypted.rst       |  180 ++-
> >  MAINTAINERS                                   |   12 +
> >  drivers/char/tpm/Kconfig                      |    4 +-
> >  drivers/char/tpm/st33zp24/st33zp24.c          |    5 +-
> >  drivers/char/tpm/tpm-buf.c                    |  153 +-
> >  drivers/char/tpm/tpm-chip.c                   |    6 +-
> >  drivers/char/tpm/tpm-interface.c              |   42 +-
> >  drivers/char/tpm/tpm-sysfs.c                  |   71 +-
> >  drivers/char/tpm/tpm.h                        |   50 +-
> >  drivers/char/tpm/tpm1-cmd.c                   |   90 +-
> >  drivers/char/tpm/tpm2-cmd.c                   |  683 ++++++---
> >  drivers/char/tpm/tpm2-sessions.c              | 1274 ++++++-----------
> >  drivers/char/tpm/tpm2-space.c                 |  107 +-
> >  drivers/char/tpm/tpm_tis_core.c               |   10 +-
> >  drivers/char/tpm/tpm_vtpm_proxy.c             |   17 +-
> >  include/keys/trusted-type.h                   |    7 +-
> >  include/keys/trusted_tpm.h                    |    6 +-
> >  include/linux/tcg.h                           |   24 +
> >  include/linux/tcg_hash.h                      |  157 ++
> >  include/linux/tpm.h                           |   84 +-
> >  include/linux/tpm_buf.h                       |   25 +-
> >  include/linux/tpm_command.h                   |   38 +-
> >  lib/crypto/Kconfig                            |    9 +
> >  security/integrity/ima/ima_crypto.c           |    4 +-
> >  security/keys/trusted-keys/Makefile           |    3 +-
> >  security/keys/trusted-keys/tpm2key.asn1       |   24 +
> >  security/keys/trusted-keys/trusted_caam.c     |    2 +-
> >  security/keys/trusted-keys/trusted_core.c     |  236 ++-
> >  security/keys/trusted-keys/trusted_dcp.c      |    2 +-
> >  security/keys/trusted-keys/trusted_tee.c      |    8 +-
> >  security/keys/trusted-keys/trusted_tpm1.c     |  112 +-
> >  security/keys/trusted-keys/trusted_tpm2.c     |  648 ++++-----
> >  .../keys/trusted-keys/trusted_tpm2_policy.c   |  571 ++++++++
> >  .../keys/trusted-keys/trusted_tpm2_policy.h   |   80 ++
> >  tools/testing/selftests/Makefile              |    1 +
> >  .../testing/selftests/trusted-keys/.gitignore |    2 +
> >  tools/testing/selftests/trusted-keys/Makefile |   17 +
> >  tools/testing/selftests/trusted-keys/config   |   11 +
> >  .../testing/selftests/trusted-keys/dm-crypt.c |  292 ++++
> >  .../testing/selftests/trusted-keys/dm-crypt.h |   11 +
> >  tools/testing/selftests/trusted-keys/evm.c    |   59 +
> >  tools/testing/selftests/trusted-keys/evm.h    |   11 +
> >  tools/testing/selftests/trusted-keys/keys.c   |   40 +
> >  tools/testing/selftests/trusted-keys/keys.h   |   47 +
> >  .../selftests/trusted-keys/lifecycle.c        |  259 ++++
> >  .../selftests/trusted-keys/lifecycle.h        |   11 +
> >  tools/testing/selftests/trusted-keys/policy.c |  314 ++++
> >  tools/testing/selftests/trusted-keys/policy.h |   34 +
> >  .../testing/selftests/trusted-keys/validate.c |  320 +++++
> >  49 files changed, 4076 insertions(+), 2097 deletions(-)
> >  create mode 100644 include/linux/tcg.h
> >  create mode 100644 include/linux/tcg_hash.h
> >  create mode 100644 security/keys/trusted-keys/trusted_tpm2_policy.c
> >  create mode 100644 security/keys/trusted-keys/trusted_tpm2_policy.h
> >  create mode 100644 tools/testing/selftests/trusted-keys/.gitignore
> >  create mode 100644 tools/testing/selftests/trusted-keys/Makefile
> >  create mode 100644 tools/testing/selftests/trusted-keys/config
> >  create mode 100644 tools/testing/selftests/trusted-keys/dm-crypt.c
> >  create mode 100644 tools/testing/selftests/trusted-keys/dm-crypt.h
> >  create mode 100644 tools/testing/selftests/trusted-keys/evm.c
> >  create mode 100644 tools/testing/selftests/trusted-keys/evm.h
> >  create mode 100644 tools/testing/selftests/trusted-keys/keys.c
> >  create mode 100644 tools/testing/selftests/trusted-keys/keys.h
> >  create mode 100644 tools/testing/selftests/trusted-keys/lifecycle.c
> >  create mode 100644 tools/testing/selftests/trusted-keys/lifecycle.h
> >  create mode 100644 tools/testing/selftests/trusted-keys/policy.c
> >  create mode 100644 tools/testing/selftests/trusted-keys/policy.h
> >  create mode 100644 tools/testing/selftests/trusted-keys/validate.c
> > 
> > 
> > base-commit: 0caf783ff13f7742f816097f9beab830026a5983
> > -- 
> > 2.47.3
> > 
> 
> This is a good milestone version for further discussion, as it is
> unambiguous as per policy parsing and references are correct and point
> to the correct version of the user space (tpm2sh v1.4.6).
> 
> Sashiko issue are so minor that they are no worth of additional remarks.
> 
> The patch set might seem first a bit heavy but the first 20 patches
> are mainly just improvements to the TPM driver and other infrastructural
> improvements to guarantee a steady and stable data flow.
> 
> Secondly, a lot of weight comes from the extensive validation suite
> that tests against the previous review remarks:
> 
> 	$ git diff --stat next/master..tpm2-policy tools|tail -1
> 	 15 files changed, 1429 insertions(+)
> 
> So this patch set will grow over time but the growth is centered on
> validation. Other than that, it's pretty much feature complete.

For the sake of completeness, these are the fixes for the Sashiko
issues. I left out kselftest changes because they are not relevant
for the review.

diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-interface.c
index f2081d34fdd4..1e8da4affa1f 100644
--- a/drivers/char/tpm/tpm-interface.c
+++ b/drivers/char/tpm/tpm-interface.c
@@ -434,7 +434,7 @@ int tpm_pm_suspend(struct device *dev)
 
 	rc = tpm_try_get_ops(chip);
 	if (rc) {
-		/* Can be safely set out of locks, as no action cannot race: */
+		guard(mutex)(&chip->tpm_mutex);
 		chip->flags |= TPM_CHIP_FLAG_SUSPENDED;
 		goto out;
 	}
@@ -476,6 +476,7 @@ int tpm_pm_resume(struct device *dev)
 	if (chip == NULL)
 		return -ENODEV;
 
+	guard(mutex)(&chip->tpm_mutex);
 	chip->flags &= ~TPM_CHIP_FLAG_SUSPENDED;
 
 	return 0;
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 8d55c5c46ea9..6e32d490e543 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -809,7 +809,9 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	int rc = -EIO;
 	u16 val, len;
 
-	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
+	/* The response HMAC does not cover the handle. */
+	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle) ||
+	    tpm2_handle_mso(keyhandle) != TPM2_MSO_VOLATILE)
 		return -EIO;
 
 	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 3490fea2e0e1..e4cb11c0073a 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -16,6 +16,7 @@
  * the TCG TPM Interface Spec version 1.2, revision 1.0.
  */
 
+#include <linux/cleanup.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
@@ -1371,6 +1372,7 @@ int tpm_tis_resume(struct device *dev)
 	struct tpm_chip *chip = dev_get_drvdata(dev);
 	int ret;
 
+	guard(mutex)(&chip->tpm_mutex);
 	ret = tpm_chip_start(chip);
 	if (ret)
 		return ret;
@@ -1386,10 +1388,7 @@ int tpm_tis_resume(struct device *dev)
 		tpm1_do_selftest(chip);
 
 	tpm_chip_stop(chip);
-
-	ret = tpm_pm_resume(dev);
-	if (ret)
-		return ret;
+	chip->flags &= ~TPM_CHIP_FLAG_SUSPENDED;
 
 	return 0;
 }
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index ee96f74ba57b..369e26c25f10 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -291,7 +291,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (hash < 0)
 		return hash;
 
-	if (!private->keyhandle)
+	if (!private->keyhandle ||
+	    private->blobauth_len > hash_digest_size[private->hash])
 		return -EINVAL;
 
 	rc = tpm_try_get_ops(chip);

Br, Jarkko
