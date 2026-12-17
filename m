Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551477;
	b=rdWiluW7j6JNMLnoJz6zkX1iaN0DICIwsTeCOUpYlxwP6VZ8TA7vgXcUPYrKdhODOrK5
	 h0/KaqjyVl9aGQOUS79ED15UePLD3Mi+rOEwuCJEexGQ3Sfdz9QGj5+bUr7k6CjpLZoae
	 4p0qekLaUzGEKiNPeqdtEwm/5WM+8g504kOmtyjz5jRBt/g9zuuuslh7wPLTJXuViDWE9
	 3I+R+G4TmwCCsqQFrhPz8My4nLkEINUNSFEr4GeJ/9QegBQhah0iUnwk6hll1lXN8cAXQ
	 TuI+6eGF5Bv/3hKw8yct35X6oVFKX1/km/IJK+N2P4FgiwuaMtY8n/JmiRJBx8ecSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zQINuH9Rj/gtvn82CE/9Rt9kMTTSP3ML8o3wVKrpj/Q=;
	b=BIPgoJox7T33JVY5LGqAaxa7Uojnywak24E4V5hVyWGz0pZG4aKxcVRTbPR+fk21XnCu
	 U1M0cQPlqUyOc4/6daGv7HZLWvAqxTGMR++oWsPvF9EB424KWx1IHVdxYIt9piLJMTGeS
	 SOaQ2/mgDvWs/lOQND8g9PsUEp/q6lVH8E6xZ9SWqjP+jMwD0T95PrBXAtRU4hbe45XG5
	 j9ibpBxOarWbWsokI5Qy1poO6yoN2bA/nt0WxCXXYV6XtgNGIjJmjDuk0uIYzdXC6NQo1
	 gHcbhwUKiQQukYpfm0KCbHFLjmrAX5L6s6KtBf03z2cWHORq4ZoGyDudBQZ8tRY6sAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1qcq2HO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F083B606A332;
	Thu, 17 Dec 2026 23:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1qcq2HO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3ECC11F000DC;
	Thu, 17 Dec 2026 23:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551476;
	bh=zQINuH9Rj/gtvn82CE/9Rt9kMTTSP3ML8o3wVKrpj/Q=;
	h=From:To:Cc:Subject:Date;
	b=m1qcq2HO3jaNcf4swLftcRD1RyNXR0jJB2eRRVxt27IyIDYSTDHniwk4YlJHpYJRe
	 3TOXPPjti2h8dTwM3/B1usKkOYb/40VJ5Old6W/VTXyZwO+gVoeijUK8pQjVkiAcvd
	 GunYTuTRPU9KiGVYl9MFYSgzFmb4eiko3xy2dArHLp5f9OJ532O9PuWEMKLAqjiDS2
	 yY9niy5NxvF87qXYD5jm1z2A8adzSZzuER3xuj2ZH2o/BaU8ZiRlmx3322RgPDdl4G
	 iuuBLe7F6Dxve1ka+ZGuNbr189GeU5oY1yP8a0dOk6ok51qXmqazzscgFe57r7SP9P
	 /Strm4HMMzp7Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
Date: Fri, 18 Dec 2026 01:50:28 +0200
Message-ID: <20261217235106.2732079-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

OVERVIEW
========

To unlock a disk with a PCR-bound trusted key, the initramfs currently
sets up a TPM policy session and passes its handle to the kernel with
policyhandle=. This series lets the initramfs load a TPMKey file [1]
containing both the sealed disk key and the policy commands. The kernel
checks the policy digest against authPolicy in the object's public area
and replays the commands in its own session. The volume key stays in
the kernel. Userspace gets the serial number of the trusted key.

My goal is to help standardize TPMKey. Loading files produced by
independent implementations gives us a way to find ambiguities in the
draft before we commit to a common format.

SCOPE OF THE SERIES
===================

The first 26 patches can be reviewed without the policy interpreter.
They include fixes, TPM driver cleanups, shared TCG hash helpers and
support for hierarchy parents. In particular, the TPM driver now builds
commands in one 8 KiB buffer per chip and handles both HMACs in
tpm_transmit_cmd(). TPM2_Shutdown and TPM2_FlushContext no longer need
a fresh allocation.

    $ git diff --shortstat next/master..tpm2-policy
     49 files changed, 3558 insertions(+), 2674 deletions(-)

That is 884 lines net. The selftests account for 669, documentation for
101 and MAINTAINERS for 12. The remaining 32 files grow by 102 lines
in total. In particular, drivers/char/tpm/ shrinks by 497 lines.
Much of the churn comes from converting existing TPM commands to use
the shared buffer and the common HMAC code.

With CONFIG_TCG_TPM2_HMAC, bus protection is now opt-in. To retain the
previous NULL hierarchy and SHA-256 settings, boot with:

    tpm.integrity_hierarchy=null

To use a salting primary under the owner hierarchy instead, for example:

    tpm.integrity_hierarchy=owner tpm.integrity_hash=sha384

The defaults are tpm.integrity_hierarchy=off and tpm.integrity_hash=sha256.
Selecting a hierarchy enables bus protection. The TPMKey file specifies
the storage parent, and the object's Name algorithm selects the policy
session hash. PolicyAuthValue requires an HMAC even with encryption off.

POLICY ENCODING
===============

Section 4.1.2 of the draft [1] defines commandPolicy as a "fully
marshalled, TPM ordered, command body". For PolicyPCR the order on the
wire differs from the order used to calculate the policy digest:

    TPM command:    size || pcrDigest || pcrs
    Policy hash:    pcrs || pcrDigest

I chose policy hash order for commandPolicy to match Ken Goldman's
tsspolicymaker in ibmtss [2] and files written by openssl_tpm2_engine
[3]. This lets the kernel hash the PCR selection and digest as stored.

For PolicyCounterTimer, tsspolicymaker hashes operandB || offset ||
operation and uses that hash to extend the policy digest. The kernel
reads those three fields from commandPolicy and adds the size prefix
for operandB when it sends the command to the TPM.

I propose documenting these two exceptions in section 4.2 of the draft.

EXAMPLES
========

The examples use tpm2sh 1.5.1 [4] and an empty owner authorization.
The parent handle 40000001 tells tpm2sh and the kernel to create the
same TCG H-2 storage primary under the owner hierarchy. The kernel
requires CAP_SYS_ADMIN for this.

1. Unlock a disk from the initramfs

Take a plain dm-crypt volume on /dev/vdc with a 64-byte AES-XTS key
backed up offline as volume.key. On a system using systemd-stub, PCR 7
measures the Secure Boot policy and PCR 11 covers the unified kernel
image and boot phases. Seal the key at the point in the initramfs
where the disk will be unlocked:

    tpm2sh seal 40000001 sha256 -I volume.key -O volume.pem \
        --policy 'pcr(sha256:7,11)'

On subsequent boots, load volume.pem and refer to the trusted key by
name in the dm-crypt table:

    id=$(tpm2sh load 40000001 --kernel volume -I volume.pem)
    sectors=$(blockdev --getsz /dev/vdc)
    dmsetup create data --table \
        "0 $sectors crypt aes-xts-plain64 :64:trusted:volume 0 /dev/vdc 0"
    keyctl unlink "$id" @u

dm-crypt copies the key when it loads the table, so /dev/mapper/data
remains usable after the initramfs unlinks the key.

2. Allow a recovery image to unlock the same disk

Boot the recovery image and save the digest of PCRs 7 and 11 at the
disk unlock step. Carry recovery.sum back to the normal image on
trusted media:

    bank=/sys/class/tpm/tpm0/pcr-sha256
    cat "$bank/7" "$bank/11" | xxd -r -p | sha384sum > recovery.sum

Seal the same volume key once for both boot paths. The first branch
uses the current PCR values. The second uses the SHA-384 digest of
the two saved SHA-256 PCR values:

    recovery=$(cut -d ' ' -f1 recovery.sum)
    tpm2sh seal 40000001 sha384 -I volume.key -O dual.pem \
        --policy "pcr(sha256:7,11) or pcr(sha256:7,11:$recovery)"

Both images load dual.pem instead of volume.pem in example 1. On a
recovery boot the first PolicyPCR fails. The kernel issues PolicyRestart
and tries the recovery measurements. The dm-crypt table is unchanged.

3. Protect the EVM key across boots

EVM needs the same HMAC key on each boot to verify file metadata.
Seal a master key to the boot measurements and use it to wrap the
kernel-generated EVM key:

    head -c 32 /dev/urandom | tpm2sh seal 40000001 sha256 \
        --policy 'pcr(sha256:7,11)' -O master.pem
    tpm2sh load 40000001 --kernel master -I master.pem
    evm=$(keyctl add encrypted evm-key 'new trusted:master 32' @u)
    keyctl pipe "$evm" > evm.blob

On subsequent boots, restore the two keys before enabling EVM:

    tpm2sh load 40000001 --kernel master -I master.pem
    keyctl add encrypted evm-key "load $(cat evm.blob)" @u

4. Approve a new OS image without resealing the disk key

A school issues laptops before it knows the PCR 11 value for next
term's image B. Unlike the recovery image in example 2, B cannot be
included in a PolicyOR at provisioning time.

For a test machine running image A, use an EC test key in signer.pem.
Sign the PCR 11 assertion and require PCR 7 to match for every image:

    tpm2sh seal 40000001 sha384 -I volume.key -O A.pem \
        --policy 'sha256:signer.pem:pcr(sha256:11)' \
        --policy 'pcr(sha256:7)'

On the signing machine, put B's expected PCR 11 value at unlock in
pcr11-b.bin (32 raw bytes). The policy session uses the object's Name
algorithm, SHA-384, even though the PCR bank and signer use SHA-256.
For a 24-PCR bank, append B's approval offline, without the TPM or the
volume key:

    digest=$(sha384sum < pcr11-b.bin | cut -d ' ' -f1)
    tpm2sh seal 40000001 sha384 --approve A.pem -O AB.pem \
        --policy "sha256:signer.pem:pcr(sha256:11:$digest)"

    policy:        PolicyAuthorize(K, ref, TPM_ALG_NULL), PolicyPCR(7)
    authPolicy[0]: PolicyPCR(11, A), PolicyAuthorize(K, ref, sigA)
    authPolicy[1]: PolicyPCR(11, B), PolicyAuthorize(K, ref, sigB)

Only the list of approvals changes. Both images load AB.pem. A's
signature remains valid even after its entry is removed. In production,
keep the release signing key with the publisher.

NVMe-oF AUTHENTICATION
======================

In the discussion of NVMe authentication [7, 8], Hannes Reinecke asked
whether the host can look up a trusted key by serial in the session
keyring.

Test 0x10 demonstrates this lookup. It moves a PCR-bound trusted key
from the user keyring to the session keyring and grants read and search
to possessors only. A read by serial returns the sealed blob. The same
read from a new session fails with EACCES. To run the test with an
empty owner authorization:

    cd tools/testing/selftests/trusted-keys
    TRUSTED_KEYS_EMPTY_OWNER=1 ./validate.sh -t 0x10

In v10, nvme_dhchap_lookup_key() calls lookup_user_key() with
KEY_NEED_SEARCH and checks that the key has type "dhchap".

The next step is to wrap the DH-HMAC-CHAP secret with a trusted master
as in example 3. At boot, the kernel could unwrap the secret and create
a "dhchap" key. The initramfs would pass that key's serial number as
kxchap_host_key. The plaintext would stay in the kernel.

HIBERNATION UNDER LOCKDOWN
==========================

Matthew Garrett's RFC [9] asks whether a hibernation key belongs in
trusted keys. A PCR policy determines which boots may recover a secret.
Lockdown also requires proof that the kernel created the image and that
the image has remained intact since hibernation.

The RFC can reuse the per-chip command buffer, bounds-checked response
readers, hierarchy selection for the salting primary and the common
path for computing command and response hashes. For instance, the
response parsing in RFC patch 10 can build on tpm_buf_read*().

The RFC still needs a way to establish kernel-only state across boots.
It proposes an EFI measurement in PCR 5 and a reserved NV index. The
TPM driver would need NV operations including TPM2_NV_ReadPublic, an
attestation key and audited sessions to prove the signing key's origin.
The PM code must sign the image, verify it before restoring memory and
enforce the lockdown and virtual TPM restrictions.

BACKGROUND
==========

James Bottomley included policy support in his 2019 ASN.1 work and
posted a sealed key series in 2024 [5]. I started from James Prestwood's
asymmetric TPM key series [6] and used tpm2-tpmkey and
tpm2-policy-language [4] as references for the decoder and compiler.

James Bottomley pointed out that the policy session must use the
object's Name algorithm. James contributed the hash and HMAC helpers
and changes to KDFa and session hashing. Following review by Eric
Biggers and Jason Gunthorpe, the helpers use the crypto library in a
shared TCG header to avoid a dependency on tpm.ko.

BREAKDOWN
=========

  01-03  Validate key attributes and primaries. Fix the unseal session tag.
  04-08  Reduce TPM space copies and reuse the per-chip command buffer.
  09-16  Separate HMACs from bus encryption and validate TPM responses.
  17-19  Share TCG algorithm identifiers and hash helpers.
  20-26  Create hierarchy primaries and select bus protection at boot.
  27-32  Decode, verify and replay policies. Size payloads to the blob.
  33-34  Support PolicyOR and PolicyAuthorize alternatives.
  35-37  Document the TPMKey format and policy commands.
  38     Exercise key provisioning and recovery through trusted keys.

REFERENCES
==========

[1] ASN.1 Specification for TPM 2.0 Key Files, sections 3.1.8, 4.1.2 and 5
    https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
[2] IBM TSS policy maker
    https://github.com/kgoldman/ibmtss/blob/master/utils/policymaker.c
[3] James Bottomley on policy hash order
    https://lore.kernel.org/r/c63f807675e92ee291b9b4eff7f47658b24db654.camel@HansenPartnership.com/
[4] tpm2-library and tpm2sh 1.5.1
    https://github.com/puavo-org/tpm2-library/tree/1.5.1
[5] James Bottomley's sealed key series
    https://lore.kernel.org/r/20240524130459.21510-1-James.Bottomley@HansenPartnership.com/
[6] James Prestwood's asymmetric TPM key series
    https://lore.kernel.org/r/20200518172704.29608-1-prestwoj@gmail.com/
[7] Hannes Reinecke, nvme-auth: switch to use the kernel keyring, v10
    https://lore.kernel.org/r/20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org/
[8] Hannes Reinecke on serial lookup in the session keyring
    https://lore.kernel.org/r/c9679b24-c2a3-412a-b9cc-9560827cb076@suse.de/
[9] Matthew Garrett, Make hibernation work with lockdown
    https://lore.kernel.org/r/20261008132532.1155166-1-matthewg@nvidia.com/

CHANGES
=======

v5:
- Move hierarchy parent support before policy sessions.
- Select bus protection with tpm.integrity_hierarchy and the session
  hash with tpm.integrity_hash. Default to off and sha256, respectively.
- Expose the salting primary's Name as integrity_name. Keep null_name
  as an alias for the NULL hierarchy.
- Serialize access to the shared command buffer on resume. Reject
  non-transient primary handles and limit blobauth to the object's
  digest size before sealing.
- Replace the C selftest with Bash and tpm2sh 1.5.1. Test lookup by
  serial in the session keyring. Check the trusted key backend before
  reloading trusted.ko.

v4:
- Accept only policy hash order for PolicyPCR: the PCR selection followed
  by the digest without a size prefix. Use TPM wire order only on replay.
- Accept empty policy and authPolicy sequences in TPMKey files.
- Skip signed branches whose PolicyCommandCode rules out TPM2_Unseal so
  that a later branch can authorize the operation.
- Serialize the ST33ZP24 resume self-test with other users of the per-chip
  buffer. Propagate TPM errors from tpm2_init_bank_info().
- Add the missing Fixes tag for the response session attribute check.
  Use struct_size_t() for trusted key quota accounting.
- Add regression tests for empty policy sequences and a signed
  TPM2_Duplicate branch preceding TPM2_Unseal in a SHA-384 policy.
- Probe module support at run time, handle TPM renumbering on rebind and
  retry removal of busy dm-crypt mappings. Check for OpenSSL 3 using the
  target headers and skip tests with missing prerequisites.

v3:
- Adapt PolicyAuthorize from James Bottomley's sealed key series [5].
  Compute approved digests before taking the TPM and load the signer once
  across retries. Allocate signer state only for signed policies.
- Put PolicyOR or PolicyAuthorize first and run the common commands after
  a branch succeeds. Drop nested PolicyOR and reject PolicyPassword in
  embedded policies. External sessions still work with policyhandle=.
- Reuse the TPM command buffer and copy only modified TPM space data.
  Size trusted key payloads to avoid charging every key for a 2 KiB blob.
- Add a trusted-keys selftest covering policy replay, dm-crypt and EVM
  recovery, module reload and TPM driver rebinding.

v2:
- Use the object's name algorithm for policy verification and replay
  (SHA-1, SHA-256, SHA-384 or SHA-512). Handle partial KDFa blocks.
- Split the HMAC changes out of the policy session patch. Keep salting
  and parameter encryption conditional on CONFIG_TCG_TPM2_HMAC.
- Follow the policy digest order for PolicyPCR and PolicyCounterTimer.
- Support nested PolicyOR branches with PolicyRestart. Raise the limits
  to 24 commands and 2048 bytes to fit eight SHA-512 PCR branches.
- Decode and verify the blob before acquiring the TPM. Check the primary
  name, response session attributes and unseal parameter size.
- Split up the preparatory changes and expand the TPMKey documentation.

VERSIONS
========

[v1] https://lore.kernel.org/r/20261207163555.1045690-1-jarkko@kernel.org/
[v2] https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
[v3] https://lore.kernel.org/r/20261216210111.2704474-1-jarkko@kernel.org/
[v4] https://lore.kernel.org/r/20261217000802.3450604-1-jarkko@kernel.org/

Cc: linux-crypto@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-security-module@vger.kernel.org
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: David Gstir <david@sigma-star.at>
Cc: David Howells <dhowells@redhat.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Kees Cook <kees@kernel.org>
Cc: Matthew Garrett <matthewg@nvidia.com>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Peter Huewe <peterhuewe@gmx.de>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Sumit Garg <sumit.garg@kernel.org>

James Bottomley (3):
  tcg: Add hash and HMAC helpers for TCG algorithm identifiers
  tpm2-sessions: Handle partial output blocks in tpm2_kdfa()
  tpm2-sessions: Use the session hash for command and response HMACs

Jarkko Sakkinen (35):
  KEYS: trusted: Validate public_len before reading key attributes
  tpm: Validate the primary before returning its handle
  KEYS: trusted: Always use TPM2_ST_SESSIONS for TPM2_Unseal
  tpm: Look up command attributes once per TPM space command
  tpm: Copy only modified data in tpm2_save_space()
  KEYS: trusted: Inline tpm2_buf_append_auth()
  tpm2-sessions: Resolve handle names before building commands
  tpm: Reuse a per-chip command buffer
  tpm2-sessions: Drop TPM2_NAME_SIZE
  tpm2-sessions: Decouple session HMACs from bus encryption
  tpm: Handle session HMACs in tpm_transmit_cmd()
  tpm-buf: Make tpm_buf_read*() fallible
  KEYS: trusted: Allow TPM2 blobauth up to the largest name digest
  KEYS: trusted: Accept short TPMKey unseal payloads
  tpm2-sessions: Reject mismatched response session attributes
  KEYS: trusted: Validate the TPM2_Unseal response parameter area
  tcg: Move algorithm identifiers to linux/tcg.h
  MAINTAINERS: Add an entry for the TCG headers
  tpm: Use a static parameter body in tpm2_create_primary()
  tpm: Export tpm2_create_primary()
  tpm: Allow persistent hierarchies in tpm2_create_primary()
  KEYS: trusted: Resolve TPMKey hierarchy parents
  tpm2-sessions: Select the bus protection hierarchy and hash at boot
  KEYS: trusted: Recognize optional TPMKey fields
  tpm2-sessions: Add policy sessions using the object name algorithm
  KEYS: trusted: Verify embedded TPMKey policies
  KEYS: trusted: Decode TPMKey blobs before taking TPM operations
  KEYS: trusted: Replay embedded TPMKey policies on unseal
  KEYS: trusted: Size payloads for larger TPMKey policies
  KEYS: trusted: Support TPMKey PolicyOR branches
  KEYS: trusted: Support signed TPMKey policies with PolicyAuthorize
  docs: trusted-encrypted: Correct the TPMKey field descriptions
  docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
  docs: trusted-encrypted: Describe embedded TPMKey policies
  selftests: trusted-keys: Exercise TPMKey policies and key recovery

 Documentation/ABI/stable/sysfs-class-tpm      |   13 +
 .../admin-guide/kernel-parameters.txt         |   15 +
 .../security/keys/trusted-encrypted.rst       |  204 ++-
 Documentation/security/tpm/tpm-security.rst   |   79 +-
 MAINTAINERS                                   |   12 +
 drivers/char/tpm/Kconfig                      |   14 +-
 drivers/char/tpm/st33zp24/st33zp24.c          |    5 +-
 drivers/char/tpm/tpm-buf.c                    |  229 +--
 drivers/char/tpm/tpm-chip.c                   |    7 +-
 drivers/char/tpm/tpm-interface.c              |   72 +-
 drivers/char/tpm/tpm-sysfs.c                  |  103 +-
 drivers/char/tpm/tpm.h                        |   68 +-
 drivers/char/tpm/tpm1-cmd.c                   |   90 +-
 drivers/char/tpm/tpm2-cmd.c                   |  646 ++++---
 drivers/char/tpm/tpm2-sessions.c              | 1486 +++++------------
 drivers/char/tpm/tpm2-space.c                 |  113 +-
 drivers/char/tpm/tpm_tis_core.c               |   17 +-
 drivers/char/tpm/tpm_vtpm_proxy.c             |   17 +-
 include/keys/trusted-type.h                   |    8 +-
 include/keys/trusted_tpm.h                    |   15 +-
 include/linux/tcg.h                           |   24 +
 include/linux/tcg_hash.h                      |  157 ++
 include/linux/tpm.h                           |  104 +-
 include/linux/tpm_buf.h                       |   40 +-
 include/linux/tpm_command.h                   |   49 +-
 lib/crypto/Kconfig                            |    9 +
 security/integrity/ima/ima_crypto.c           |    4 +-
 security/keys/trusted-keys/Makefile           |    3 +-
 security/keys/trusted-keys/tpm2key.asn1       |   24 +
 security/keys/trusted-keys/trusted_caam.c     |    2 +-
 security/keys/trusted-keys/trusted_core.c     |  272 ++-
 security/keys/trusted-keys/trusted_dcp.c      |    2 +-
 security/keys/trusted-keys/trusted_tee.c      |    8 +-
 security/keys/trusted-keys/trusted_tpm1.c     |  295 ++--
 security/keys/trusted-keys/trusted_tpm2.c     |  695 ++++----
 .../keys/trusted-keys/trusted_tpm2_policy.c   |  592 +++++++
 .../keys/trusted-keys/trusted_tpm2_policy.h   |   70 +
 tools/testing/selftests/Makefile              |    1 +
 tools/testing/selftests/trusted-keys/Makefile |    9 +
 .../testing/selftests/trusted-keys/common.sh  |   58 +
 tools/testing/selftests/trusted-keys/config   |   12 +
 tools/testing/selftests/trusted-keys/crypt.sh |   54 +
 tools/testing/selftests/trusted-keys/evm.sh   |   42 +
 .../selftests/trusted-keys/fixtures.sh        |   43 +
 tools/testing/selftests/trusted-keys/keys.sh  |   40 +
 .../selftests/trusted-keys/lifecycle.sh       |  103 ++
 .../testing/selftests/trusted-keys/policy.sh  |   22 +
 tools/testing/selftests/trusted-keys/tests.sh |  197 +++
 .../selftests/trusted-keys/validate.sh        |   88 +
 49 files changed, 3558 insertions(+), 2674 deletions(-)
 create mode 100644 include/linux/tcg.h
 create mode 100644 include/linux/tcg_hash.h
 create mode 100644 security/keys/trusted-keys/trusted_tpm2_policy.c
 create mode 100644 security/keys/trusted-keys/trusted_tpm2_policy.h
 create mode 100644 tools/testing/selftests/trusted-keys/Makefile
 create mode 100644 tools/testing/selftests/trusted-keys/common.sh
 create mode 100644 tools/testing/selftests/trusted-keys/config
 create mode 100644 tools/testing/selftests/trusted-keys/crypt.sh
 create mode 100644 tools/testing/selftests/trusted-keys/evm.sh
 create mode 100644 tools/testing/selftests/trusted-keys/fixtures.sh
 create mode 100644 tools/testing/selftests/trusted-keys/keys.sh
 create mode 100644 tools/testing/selftests/trusted-keys/lifecycle.sh
 create mode 100644 tools/testing/selftests/trusted-keys/policy.sh
 create mode 100644 tools/testing/selftests/trusted-keys/tests.sh
 create mode 100755 tools/testing/selftests/trusted-keys/validate.sh


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3

