Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817441;
	b=IL0E5M/MWjnryRFVcXkUqMbbkTJQlsl70UHfaQGVG0SpnxqghDwytnGb6eLhYgqoNxv5
	 Qpm5DxZIGs6/xOA6gZKDqMFjH5pmmF4r/2fLkDhR35z8J1vRI5Gx5rs2e6umCV9NO2SMK
	 bO/QqVMlWAmiLuJ0KMk6QiIlA8zykcHSCRPkFY8KQLtBem6q+xMGoajOUllfE1pTC8vaH
	 xp8Zbiz6qyOIxxvmLz+glbz433r8uxyxMhMnJ9n0ZTOm8aRAMxfLhr/birHACMbUHbGkI
	 eoPDtDPXprFdX+56H1/wp17Hlp6FvZsx+lAAYqil2CXoo9VX9zoQOo32Cxp3Miy4Iew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817441;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=jv/ocq4JIZK3mTLfBKehL5NZhFjxK1Pn6hWjH0Pxa5Y=;
	b=5F8qWdDLS8vsoya25nvLu+h0KwlfTyaEnlPNedcGeGt6j/TaPFeU/Cf1z6zy0k97NUFZ
	 85QArliNi4qU0+gfOiQn/wM45HuDapJCQXuRvm46F999++js1YkxpwYwCJmUZBHxQmpBl
	 E6bgOktxMFZoI5zzGyH+HDWI80ntxWF3LBfYnsXjbRnrVvLp9uMI4AMYS7EtRQPdi23v2
	 gEeg3tK4id4U8JfIScBpJN3EorxRx0mIUnqASIUPNiiErNNWGPZ3mfdlkq+EbVOmmzPMq
	 Hta+AZFYCafswP2wMOpWGSK/KcgtAUHa4oUGRTm6shPhxJ9BGKBQ1FUZXYejZd57avg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=GUBaKbse;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DE2606A31A;
	Mon, 21 Dec 2026 01:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=GUBaKbse
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=Content-Type:MIME-Version:Message-ID:Subject:
	To:From:Date:cc:to:subject:message-id:date:from:content-type:in-reply-to:
	references:reply-to; bh=jv/ocq4JIZK3mTLfBKehL5NZhFjxK1Pn6hWjH0Pxa5Y=; b=GUBaK
	bseaojdEDuqVzVW54kkBWk7BbzIFZv+WmR6pfNwxaURVRR085tkNEFlPbQholdzoqAwdDzIDjziiI
	18nwF2H/ASIwx0YjuewBspmR+/8ye+7YHQfhw98ZxWeA73aW3sjRs/bU4v1Zt2uCUHlcrCHLz0BxB
	/bjnyVU3j8X94NswjgA7Q7938NZVIUVpQtT7BrxNvzVxuKgTGH5rkimaZYpVx7ZWBajyCl9w9ng+Q
	SuYx1O4cpawdi2qnm2i7yZO8pQSnDz/azmgUqW9WtOoxDeotPsaNoqbRGIEWDKdSjXP7+UjhBNtds
	GOknbRcwhqkFw+RqQAburruDwb1yw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xfSRG-0000000BaF4-41VG;
	Mon, 21 Dec 2026 09:43:48 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 21 Dec 2026 09:43:46 +0800
Date: Mon, 21 Dec 2026 09:43:46 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	"David S. Miller" <davem@davemloft.net>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>
Subject: [GIT PULL] Crypto Update for 7.5
Message-ID: <ayiEUs9V4ZRYrk7M@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus:

The following changes since commit 26ca5f34841f0a86d0883664a1c13be89a01d351:

  crypto: ccp - Make usage of sev_cmd_mutex more granular (2026-11-04 13:46:50 +0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/herbert/crypto-2.6 tags/v7.5-p1

for you to fetch changes up to b4ad2021a7c1b66188b13649a5b6c10c13dd6f56:

  crypto: bcm - Drop the session count on AEAD init failure (2026-12-17 19:25:21 +0800)

----------------------------------------------------------------
This update includes the following changes:

API:

- Use drbg and jitterentropy lib/crypto API in algif_rng.
- Remove rng API.
- Allow gcm(aes) for privileged users in algif_aead.

Algorithms:

- Reject unusable instance creation in pcrypt.
- Add lib/crypto for jitterentropy and drbg.
- Use lib/crypto aes and chacha in adiantum.
- Drop the blowfish x86 assembly code.
- Remove simd
- Remove aead support from cryptd.

Drivers:

- Add AES-XTS for the H616 in sun8i-ce.
- Enable three-service mode for QAT GEN5 devices.
- Split the qce driver into core and crypto parts.
- Revert qce BROKEN marking.
- Remove hifn_795x.
- Remove padlock-sha.
- Remove geode-aes.
- Remove ixp4xx hwrng.
- Add JHB100 support in starfive.
- Add spacc.
----------------------------------------------------------------

Ahsan Atta (1):
      crypto: qat - clear fw_loader pointer on adf_ae_init() failure

Andrew Gigena (1):
      dt-bindings: crypto: ice: document sm8150 compatible

Antonio Quartulli (2):
      crypto: pcrypt - Make sure the instance can be found by the requested name
      crypto: tcrypt - Wrap the driver name in the pcrypt speed example

Arina Kharlamova (1):
      hwrng: cavium - Unregister the hwrng before unmapping the PF registers

Artem Novak (1):
      crypto: tcrypt - avoid 32-bit overflow in throughput calculation

Arun Iyengar (4):
      crypto: sun8i-ce - Add AES-XTS for the H616
      crypto: ecc - Keep the random initial Z below 2^521 on P-521
      crypto: ecc - Fix P-521 scalar multiplication for small scalars
      crypto: ecc - Add KUnit test for P-521 public key generation

Avi Weiss (1):
      rhashtable: Fix safe iterator cursor substitution

Bairavi Alagappan (2):
      crypto: qat - enable three-service mode for QAT GEN5 devices
      Documentation: qat: document three-service mode for QAT GEN5 devices

Bartosz Golaszewski (11):
      crypto: qce - Fix HMAC self-test failures for empty messages
      crypto: qce - Reject messages shorter than a block for AES-XTS
      crypto: qce - Use a fallback for AES-CTR with a partial final block
      crypto: qce - Use fallback for fragmented skcipher payloads
      crypto: qce - Don't modify the TFM context for per-request fallback
      crypto: qce - Use a fallback for CCM with a partial final block
      crypto: qce - Use fallback for CCM with a fragmented payload
      crypto: qce - Only register algos if the user really wants it
      Revert "crypto: qce - Mark QCE as BROKEN"
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

Brian Norris (1):
      hwrng: cctrng - Discard pm_runtime_put_autosuspend() return value

Bruno Meneguele (2):
      crypto: algapi - add REQ_VIRT to shash/scomp type check
      crypto: tegra - Fix empty message check on cmac final()

Changwei Zou (2):
      crypto: caam - Fix wrong unmap operations
      crypto: caam - Use bounce buffer for unaligned RSA destination buffers

Dan Carpenter (10):
      pkcs7: Don't trust a blacklisted certificate
      certs: Fix error checking in is_key_on_revocation_list()
      pkcs7: Clear the ->verified flag before checking trust
      pkcs7: Reset the signer identifier fields and check them
      pkcs7: Fix support for subjectKeyIdentifier signers
      pkcs7: Reject signed attributes with an indefinite length
      crypto: rsassa-pkcs1 - Fix check for no hash prefix
      crypto: ccm - Fix off-by-one in set_msg_len()
      crypto: asymmetric_keys - Fix warning in pefile_strip_sig_wrapper()
      crypto: asymmetric_keys - Print the correct offsets in PKCS#7 messages

Dan Williams (3):
      firmware_loader: Stop pinning modules on registration
      firmware_loader: Stop pinning parent device per workqueue invocation
      treewide: firmware_loader: Drop the unused @module argument

Danny Tsen (1):
      crypto: powerpc/p10-aes-gcm - Fix IPsec stall on bond failover

David Yang (2):
      hwrng: histb - fix read timeout
      hwrng: histb - use device messages

Demeter Barna (1):
      dt-bindings: crypto: qcom,inline-crypto-engine: Add SM8350

Elkin Cruz (1):
      crypto: sa2ul - fall back to software when assoclen exceeds u8 enc_offset

Eric Biggers (29):
      crypto: drbg - Don't use uninitialized stack data
      crypto: rng - Remove unnecessary inclusions of internal/rng.h
      crypto: jitterentropy - Move health check to first use
      crypto: jitterentropy - Add library API
      crypto: drbg - Use jitterentropy library API
      crypto: drbg - Add library API
      crypto: drbg - Add self-test for library API
      crypto: algif_rng - Use DRBG and jitterentropy library APIs
      crypto: stdrng - Reimplement "stdrng" using direct DRBG calls
      crypto: drbg - Remove crypto_rng support
      crypto: jitterentropy - Remove crypto_rng support
      crypto: jitterentropy - Remove the kconfig prompt
      crypto: rng - Remove the rng algorithm type
      crypto: stdrng - Make crypto_stdrng_get_bytes() take size_t
      crypto: arc4 - Remove obsolete crypto API support for ARC4
      crypto: stdrng - Mitigate FIPS RNG failures
      crypto: hifn_795x - Remove the hifn_795x driver
      crypto: adiantum - Eliminate slab memory allocation in setkey
      crypto: adiantum - Use the AES library
      crypto: x86/blowfish - Drop the Blowfish assembly code
      crypto: blowfish - Merge blowfish_common into blowfish_generic
      crypto: simd - Remove unused crypto_simd module
      crypto: cryptd - Remove unused AEAD functions
      crypto: cryptd - Remove pointless reference count
      crypto: cryptd - Remove unused CRYPTO_ALG_INTERNAL support
      crypto: cryptd - Remove pointless per-instance queue pointer
      crypto: padlock-sha - Remove driver
      crypto: geode-aes - Remove driver
      hwrng: ixp4xx - Remove driver providing no entropy

Erwin Pawliczek (1):
      crypto: ecc - Randomize the initial Z in ecc_make_pub_key()

Fabio Estevam (1):
      crypto: caam/jr - Use dedicated shutdown callback

Fang Xieyan (1):
      crypto: scomp - Bound the single-page source scratch buffer

Florian Bauckholt (2):
      crypto: asymmetric - Fix PKCS#1 decryption of an empty message
      crypto: ecdsa - Reject non-DER X9.62 signatures

Frank Li (1):
      crypto: drivers - use dmaengine_desc_set_callback()

George Abraham P (3):
      crypto: qat - validate rate limiting only for enabled services
      crypto: qat - fix rate limiting for QAT GEN6 wireless
      crypto: qat - fix telemetry command queue counts

Gleb Pesin (1):
      crypto: eip93 - return request validation errors synchronously

Gokul K (1):
      crypto: ccp - Do not hand a short INIT_EX file to the firmware

Gu Bin (3):
      hwrng: npcm - use pm_runtime_resume_and_get() in npcm_rng_read()
      hwrng: mtk - use pm_runtime_resume_and_get() in mtk_rng_read()
      hwrng: mtk - enable runtime PM before registering the RNG

Gu Bowen (1):
      crypto: asymmetric_keys - fix integer underflow in pefile_strip_sig_wrapper

Guangshuo Li (1):
      crypto: chelsio - Fix potential NULL dereference after detach

Guicai Ma (1):
      crypto: af_alg - wake up waiters on zero-length final message

Haoxiang Li (5):
      hwrng: cavium - Fix PF register mapping leak on probe failure
      crypto: marvell/cesa - Fix DMA cache leaks on hash setup errors
      crypto: marvell/cesa - Fix padding cleanup on hash setup errors
      crypto: marvell/cesa - Free hash padding when queueing fails
      crypto: caam - Fix double free in caam_qi_init()

Herbert Xu (1):
      hwrng: cctrng - Lock read and writer of circular buffer

Jean-Michel Hautbois (1):
      crypto: virtio - restore the IV of a request the virtqueue refused

Josef Schlehofer (1):
      crypto: atmel-i2c - find the bus speed behind an I2C mux

Kees Cook (1):
      crypto: x86/aria - Take the address of each asm function in one file

Keisuke Tsukuda (1):
      crypto: caam - allocate enough space for blob descriptors

Kim Phillips (3):
      crypto: ccp - unwind PSP sub-devices on partial psp_init() failure
      crypto: ccp - fix leak and stale misc_dev on SFS misc_register() failure
      crypto: ccp - fix leak and stale misc_dev on SEV misc_register() failure

Kuldeep Singh (1):
      crypto: qce - Fix xts-aes-qce for weak keys

Laveesh Bansal (5):
      crypto: asymmetric_keys/x509 - Accept a certificate with an empty subject
      crypto: asymmetric_keys/x509 - Add KUnit tests for the certificate parser
      crypto: testmgr - Add Adiantum vectors with a partial last ChaCha block
      crypto: adiantum - Use the ChaCha library
      crypto: chacha - Consolidate XChaCha initialization

Lee Jones (21):
      crypto: marvell - Fix AEAD key buffer overflow for SHA-384/512 HMAC
      crypto: nx - Fix bounce buffer copy overflow in decompress()
      crypto: sun8i-ss - Fix scatterlist array overflow for HMAC requests
      crypto: hisilicon/hpre - Fix buffer overflow on odd ECDH input size
      crypto: talitos - Remove duplicate IV unmap in AEAD encrypt path
      crypto: safexcel - Check scatterlist errors before max() for in-place
      crypto: qce - Pass mapped scatterlist count to qce_dma_prep_sgs()
      crypto: qce - Terminate RX DMA channel if TX preparation fails
      crypto: atmel-tdes - Update output IV before clearing busy flag
      crypto: caam - Check sg_nents_for_len() errors in rsa_edesc_alloc()
      crypto: aspeed - Use software fallback when cryptlen exceeds DMA buffer size
      crypto: qce - Do not free unallocated dst_tbl on CCM decrypt error path
      crypto: nx - Account for hdrsize when sizing compress() bounce output
      crypto: nx - Avoid 32-bit unsigned overflow in decompress() input check
      crypto: ccp - Validate firmware-returned blob lengths before copy_to_user()
      crypto: talitos - Include eptr upper bits in unmap_single_talitos_ptr()
      crypto: talitos - Check dma_mapping_error() in talitos_edesc_alloc()
      crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
      crypto: talitos - Check dma_map_sg() return values in ipsec_esp()
      crypto: talitos - Check dma_map_sg() return values in common_nonsnoop()
      crypto: talitos - Sync SEC1 bounce buffer for CPU before reading

Lianfeng Ouyang (6):
      dt-bindings: rng: starfive,jh7110-trng: add jhb100, drop jh8100
      hwrng: starfive - fix runtime PM and power teardown handling
      hwrng: starfive - move the SEU reseed out of the interrupt handler
      hwrng: starfive - tidy up includes and drop unused code
      hwrng: starfive - add JHB100 support
      MAINTAINERS: update the StarFive TRNG driver maintainer

Linus Walleij (1):
      crypto: stm32 - Use software for AES-CTR carry on Ux500

Manorit Chawdhry (6):
      crypto: sa2ul - remove dead code
      crypto: sa2ul - remove totally unused structure fields
      crypto: sa2ul - remove unused fields from sa_cmdl_cfg
      crypto: sa2ul - remove unused context fields
      crypto: sa2ul - remove unused macro definitions
      crypto: sa2ul - remove unused base register pointer

Martin Kaiser (1):
      hwrng: cctrng - fix usage counter in error path

Mert Seftali (1):
      crypto: ti - Use list_first_entry_or_null() in dthe_get_dev()

Mohamad Raizudeen (1):
      crypto: xcbc - use init_tfm & exit_tfm instead of cra_int & cra_exit

Muhammad Mahdi Amirpour (2):
      X.509: Use %pe to log error pointer
      certs: Fix PKCS#7 selftest error reporting

Nhat Tran (1):
      hwrng: omap - Unregister hwrng before disabling the device on remove

Pavel Popov (1):
      crypto: ccp - Drop unused <asm/cpu_device_id.h> include

Pavitrakumar Managutte (4):
      dt-bindings: crypto: Document support for SPAcc
      crypto: spacc - Add SPAcc ahash support
      crypto: spacc - add spacc autodetect support
      crypto: spacc - Add SPAcc Kconfig and Makefile

Pengpeng Hou (4):
      crypto: x86/aegis128 - select the skcipher API
      crypto: cavium/cpt - select the skcipher API
      crypto: aegis128 - select the skcipher API
      crypto: aspeed - fix debug Kconfig guard in aspeed-hace-crypto.c

Praneeth Balasubramanian (1):
      crypto: bcm - Reject requests with too many fragments

Pratik R. Sampat (4):
      crypto: ccp - Factor out the release of the SEV firmware buffers
      crypto: ccp - Allow SNP platform data to be queried after SNP INIT
      crypto: ccp - Register with fw_uploader and always fail
      crypto: ccp - Implement SNP Download Firmware EX

Randy Dunlap (2):
      hwrng: octeon - add missing MODULE_DESCRIPTION()
      rhashtable: add missing members, remove excess ones from kdoc

Rani Hod (1):
      crypto: tcrypt - restore request length in multi-update ahash speed tests

Rosen Penev (9):
      crypto: amcc - fix scatter ring full check
      crypto: cesa - clear the IRQ affinity hint before freeing the IRQ
      crypto: cesa - do not allow unbinding the device
      crypto: cesa - hash the last full SRAM chunk before the padding
      crypto: cesa - finish the HMAC outer hash when padding by hand
      crypto: cesa - keep the chained IV on the non-TDMA cipher path
      crypto: cesa - put the non-TDMA hash padding behind the data
      crypto: cesa - do not step empty hash operations on the non-TDMA path
      crypto: cesa - finish long hashes on the non-TDMA path

Ryan Brue (1):
      hwrng: mtk - wait long enough for the next word

Ryan Prinz (7):
      crypto: hisilicon/hpre - fix ECDH compute_shared_secret dst_len requirement
      crypto: dh - fix missing DH public key validation on non-FIPS kernels
      crypto: atmel-ecc - fix missing ECDH public key validation
      crypto: jitter - fix permanent health failure flag using &= instead of |=
      crypto: dh - add shared DH public key range check
      crypto: qat - fix missing DH public key validation
      crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

Sanghyun Park (1):
      crypto: geniv - copy the IV to dst for out-of-place decryption

Sean Snider (1):
      lib/lzo: check output space before writing the RLE header

Sebastian Krzyszkowiak (1):
      crypto: caam - handle empty message in ahash_finup_first

Suseendran Bhaskaran (1):
      crypto: comp - return -ENOSPC on compression destination overflow

Suyuan Wang (3):
      crypto: ccp - Require a writable file for SNP_COMMIT
      crypto: rockchip - Drop the runtime PM reference on DMA mapping errors
      crypto: rockchip - Don't unmap the destination if mapping it failed

Svyatoslav Pankratov (2):
      crypto: qat - make adf_ae_shutdown() a void function
      crypto: qat - avoid double free of authentication descriptor

T Pratham (14):
      crypto: ti - Fix spinlock inconsistency in DTHEv2
      crypto: ti - Fix potential memory corruption on highmem pages
      crypto: ti - Fix use-after-free of dev_data on DTHEv2 driver removal
      crypto: ti - Trim scatterlists to correct length in AES
      crypto: ti - Align buffers to cacheline for DMA
      crypto: ti - Separate padding buffer for src and dst
      crypto: ti - Validate sg_nents_for_len() return value in DTHEv2 AES
      crypto: ti - Validate sg_nents_for_len() return value in DTHEv2 AEAD
      crypto: ti - Terminate DMA on all error paths in AES to clear descriptors
      crypto: ti - Terminate DMA on all error paths in AEAD to clear descriptors
      crypto: ti - Do AEAD software fallback on only ENOMEM
      crypto: ti - Correct AEAD tag operations against dma cache invalidation
      crypto: ti - Change lengths in AES to u64 to avoid potential overflows
      crypto: ti - Change lengths in AEAD to u64 to avoid potential overflows

Thomas Fourier (4):
      crypto: chelsio - unmap the IV with its mapped size
      crypto: tegra - Fix dma_free_coherent() size in tegra_sha_do_init()
      crypto: octeontx2 - initialize the hw context before mapping it
      crypto: keembay - unmap the data buffer on error in ocs_hcu_digest()

Thomas Huth (5):
      crypto: qat - Don't use -EFAULT as error code during setkey()
      crypto: fips - Add a wrapper function for checking the HMAC key length
      crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
      crypto: fips - Add back the lost key length check to the hmac(sha256) algorithm
      crypto: fips - Add back the lost key length check to the hmac(sha512) algorithm

Thorsten Blum (6):
      hwrng: cctrng - fix destination offset in cctrng_read()
      hwrng: virtio - prevent use-after-free after a failed restore
      hwrng: virtio - simplify probe_common()
      hwrng: virtio - simplify virtrng_restore()
      crypto: sa2ul - remove redundant 0x prefixes
      crypto: atmel-ecc - use guards to release i2c_list_lock

Tian Xuechen (1):
      crypto: qat - Fix potential bank resource leaks on initialization failure

Timur Kussainov (2):
      crypto: rockchip - fix inverted hash completion poll
      crypto: rockchip - fix debugfs leak when stats are disabled

Tomas Paukrt (1):
      crypto: mxs-dcp - Fix softirq locking and completion

Tycho Andersen (AMD) (3):
      crypto: ccp - Bump minimum firmware version for SEV-SNP support
      crypto: ccp - Drop support for SNP without INIT_EX
      crypto: ccp - Add firmware hints for Turin

Usama Arif (2):
      crypto: zstd - use vmalloc() for stream workspaces
      crypto: deflate - use vmalloc() for stream workspaces

Uwe Kleine-König (3):
      crypto: arm64/sm4 - Drop cpu feature table for PMULL
      crypto: arm64/ghash - Reduce boilerplate
      crypto: caam - Don't include <linux/mod_devicetable.h>

Varadarajan Narayanan (1):
      dt-bindings: crypto: qcom,inline-crypto-engine: Add IPQ5210, IPQ5424 and IPQ9650

Vladislav Dronov (1):
      crypto: rsa-pkcs1pad - reject undersized keys when encrypting and decrypting

Walter McKelvie (1):
      crypto: algif_aead - Allow gcm(aes) for privileged users

Wang Haoran (1):
      crypto: keembay - fix list_first_entry() on empty dev_list in find_dev helpers

Wanhui Fu (4):
      crypto: qat - fix error handling in adf_devmgr_add_dev()
      crypto: rockchip - fix algorithm rollback on registration failure
      crypto: caam/qi - Destroy the response FQ if qman_init_fq() fails
      crypto: bcm - Drop the session count on AEAD init failure

Wenjia Zhang (2):
      dt-bindings: crypto: qcom,inline-crypto-engine: Add Glymur support
      crypto: qce - Preserve negative destination SG errors

Wentao Liang (6):
      crypto: ixp4xx - Free the fallback cipher if context initialization fails
      crypto: chcr - Free fallback transforms when device assignment fails
      crypto: safexcel - Unwind SHA3 initialization if HMAC setup fails
      crypto: octeontx2 - Unwind allocations when AEAD initialization fails
      crypto: chelsio - Balance inflight count on invalid RFC4106 AAD length
      crypto: chelsio - Fix wrcount leak in AES encrypt and decrypt

Xiang Lei (1):
      hwrng: virtio - fix copy_data() handling of partial reads

Yuanfu Xie (3):
      crypto: mxs-dcp - initialize queues before requesting IRQs
      crypto: sahara - init dma_completion before the IRQ request
      crypto: s5p-sss - init tasklets before requesting the IRQ

Yuansheng Yang (1):
      crypto: crypto4xx - fix double-free in crypto4xx_destroy_pdr()

ZhaoJinming (2):
      crypto: omap-aes - fix NULL pointer dereference in omap_aes_remove()
      crypto: qat - free dc_data with kfree() in the error path

Ziheng Wei (1):
      crypto: sun8i-ss - clear ipad and opad pointers on setkey error

 Documentation/ABI/testing/sysfs-driver-qat         |    4 +-
 Documentation/crypto/api-rng.rst                   |   17 -
 Documentation/crypto/api-samples.rst               |   39 +-
 Documentation/crypto/api.rst                       |    1 -
 Documentation/crypto/architecture.rst              |    8 -
 .../bindings/crypto/qcom,inline-crypto-engine.yaml |   30 +-
 .../devicetree/bindings/crypto/snps,dwc-spacc.yaml |   50 +
 .../bindings/rng/starfive,jh7110-trng.yaml         |   10 +-
 Documentation/driver-api/firmware/fw_upload.rst    |    2 +-
 MAINTAINERS                                        |    4 +-
 arch/arm/configs/am200epdkit_defconfig             |    1 -
 arch/arm/configs/multi_v7_defconfig                |    1 +
 arch/arm/configs/spitz_defconfig                   |    1 -
 arch/arm64/configs/defconfig                       |    1 +
 arch/arm64/crypto/ghash-ce-glue.c                  |   10 +-
 arch/arm64/crypto/sm4-ce-gcm-glue.c                |    6 -
 arch/m68k/configs/amiga_defconfig                  |    1 -
 arch/m68k/configs/apollo_defconfig                 |    1 -
 arch/m68k/configs/atari_defconfig                  |    1 -
 arch/m68k/configs/bvme6000_defconfig               |    1 -
 arch/m68k/configs/hp300_defconfig                  |    1 -
 arch/m68k/configs/mac_defconfig                    |    1 -
 arch/m68k/configs/multi_defconfig                  |    1 -
 arch/m68k/configs/mvme147_defconfig                |    1 -
 arch/m68k/configs/mvme16x_defconfig                |    1 -
 arch/m68k/configs/q40_defconfig                    |    1 -
 arch/m68k/configs/sun3_defconfig                   |    1 -
 arch/m68k/configs/sun3x_defconfig                  |    1 -
 arch/mips/configs/decstation_defconfig             |    1 -
 arch/mips/configs/decstation_r4k_defconfig         |    1 -
 arch/mips/configs/ip32_defconfig                   |    1 -
 arch/mips/configs/rt305x_defconfig                 |    1 -
 arch/mips/configs/xway_defconfig                   |    1 -
 arch/powerpc/configs/44x/eiger_defconfig           |    1 -
 arch/powerpc/configs/44x/redwood_defconfig         |    1 -
 arch/powerpc/configs/ppc6xx_defconfig              |    2 -
 arch/powerpc/crypto/Kconfig                        |    3 +-
 arch/powerpc/crypto/aes-gcm-p10-glue.c             |  155 +-
 arch/s390/configs/debug_defconfig                  |    1 -
 arch/s390/configs/defconfig                        |    1 -
 arch/sh/configs/sh2007_defconfig                   |    1 -
 arch/sh/configs/titan_defconfig                    |    1 -
 arch/sparc/configs/sparc32_defconfig               |    1 -
 arch/x86/crypto/Kconfig                            |   13 +-
 arch/x86/crypto/Makefile                           |    3 -
 arch/x86/crypto/aria-avx.h                         |    3 +
 arch/x86/crypto/aria_aesni_avx2_glue.c             |   35 +-
 arch/x86/crypto/aria_aesni_avx_glue.c              |   29 +-
 arch/x86/crypto/aria_gfni_avx512_glue.c            |    8 +-
 arch/x86/crypto/blowfish-x86_64-asm_64.S           |  354 ---
 arch/x86/crypto/blowfish_glue.c                    |  196 --
 certs/blacklist.c                                  |    2 +
 crypto/Kconfig                                     |   61 +-
 crypto/Makefile                                    |    6 +-
 crypto/adiantum.c                                  |  510 ++--
 crypto/af_alg.c                                    |   13 +-
 crypto/algapi.c                                    |    4 +
 crypto/algif_aead.c                                |    5 +-
 crypto/algif_rng.c                                 |  111 +-
 crypto/algif_skcipher.c                            |    5 +-
 crypto/arc4.c                                      |   82 -
 crypto/asymmetric_keys/Kconfig                     |   11 +
 crypto/asymmetric_keys/Makefile                    |    1 +
 crypto/asymmetric_keys/pkcs7_parser.c              |   24 +-
 crypto/asymmetric_keys/pkcs7_trust.c               |    9 +-
 crypto/asymmetric_keys/pkcs7_verify.c              |    3 +-
 crypto/asymmetric_keys/public_key.c                |    6 +-
 crypto/asymmetric_keys/selftest.c                  |    2 +-
 crypto/asymmetric_keys/verify_pefile.c             |    7 +-
 crypto/asymmetric_keys/x509.asn1                   |    8 +-
 crypto/asymmetric_keys/x509_loader.c               |    4 +-
 crypto/asymmetric_keys/x509_parser_test.c          |  160 ++
 crypto/blowfish_common.c                           |  398 ---
 crypto/blowfish_generic.c                          |  360 ++-
 crypto/ccm.c                                       |    2 +-
 crypto/chacha.c                                    |   30 +-
 crypto/cryptd.c                                    |  294 +--
 crypto/crypto_user.c                               |    2 +-
 crypto/deflate.c                                   |    5 +-
 crypto/dh.c                                        |   40 +-
 crypto/dh_helper.c                                 |   62 +
 crypto/drbg-testvecs.h                             |  228 ++
 crypto/drbg.c                                      |  345 ++-
 crypto/drbg.h                                      |   20 +
 crypto/ecc.c                                       |   34 +-
 crypto/ecc_test.c                                  |   94 +
 crypto/ecdsa-x962.c                                |   36 +
 crypto/echainiv.c                                  |    9 +-
 crypto/geniv.c                                     |    2 +-
 crypto/hmac.c                                      |    4 +-
 crypto/jitterentropy-kcapi.c                       |  162 +-
 crypto/jitterentropy-kcapi.h                       |   17 +
 crypto/jitterentropy.c                             |    2 +-
 crypto/lz4.c                                       |    2 +-
 crypto/lz4hc.c                                     |    2 +-
 crypto/lzo-rle.c                                   |    2 +-
 crypto/lzo.c                                       |    2 +-
 crypto/pcrypt.c                                    |   17 +-
 crypto/rng.c                                       |  245 --
 crypto/rsa-pkcs1pad.c                              |    4 +-
 crypto/rsassa-pkcs1.c                              |    2 +-
 crypto/scompress.c                                 |    3 +
 crypto/seqiv.c                                     |    7 +
 crypto/sha1.c                                      |    4 +
 crypto/sha256.c                                    |    7 +
 crypto/sha512.c                                    |    7 +
 crypto/simd.c                                      |  264 --
 crypto/tcrypt.c                                    |   37 +-
 crypto/testmgr.c                                   |  109 -
 crypto/testmgr.h                                   | 1097 ++++++---
 crypto/xcbc.c                                      |   19 +-
 crypto/zstd.c                                      |    9 +-
 drivers/base/firmware_loader/sysfs_upload.c        |   50 +-
 drivers/base/firmware_loader/sysfs_upload.h        |    1 -
 drivers/char/hw_random/Kconfig                     |   13 -
 drivers/char/hw_random/Makefile                    |    1 -
 drivers/char/hw_random/cavium-rng-vf.c             |    3 +
 drivers/char/hw_random/cctrng.c                    |   51 +-
 drivers/char/hw_random/histb-rng.c                 |   20 +-
 drivers/char/hw_random/ixp4xx-rng.c                |   76 -
 drivers/char/hw_random/jh7110-trng.c               |  607 +++--
 drivers/char/hw_random/mtk-rng.c                   |   20 +-
 drivers/char/hw_random/npcm-rng.c                  |    4 +-
 drivers/char/hw_random/octeon-rng.c                |    1 +
 drivers/char/hw_random/omap-rng.c                  |    3 +-
 drivers/char/hw_random/virtio-rng.c                |   65 +-
 drivers/crypto/Kconfig                             |   65 +-
 drivers/crypto/Makefile                            |    4 +-
 drivers/crypto/allwinner/Kconfig                   |    1 +
 .../crypto/allwinner/sun8i-ce/sun8i-ce-cipher.c    |  102 +-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c  |   44 +-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h       |   21 +-
 drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c  |    9 +-
 drivers/crypto/amcc/crypto4xx_core.c               |    9 +-
 drivers/crypto/aspeed/aspeed-hace-crypto.c         |    5 +-
 drivers/crypto/atmel-aes.c                         |    3 +-
 drivers/crypto/atmel-ecc.c                         |   47 +-
 drivers/crypto/atmel-i2c.c                         |   29 +-
 drivers/crypto/atmel-sha.c                         |    6 +-
 drivers/crypto/atmel-tdes.c                        |   10 +-
 drivers/crypto/bcm/cipher.c                        |   41 +-
 drivers/crypto/caam/blob_gen.c                     |   14 +-
 drivers/crypto/caam/caamalg_qi2.c                  |    3 +
 drivers/crypto/caam/caamhash.c                     |    3 +
 drivers/crypto/caam/caampkc.c                      |  182 +-
 drivers/crypto/caam/caampkc.h                      |    7 +
 drivers/crypto/caam/compat.h                       |    1 -
 drivers/crypto/caam/jr.c                           |   11 +-
 drivers/crypto/caam/qi.c                           |    9 +-
 drivers/crypto/cavium/cpt/Kconfig                  |    1 +
 drivers/crypto/ccp/Kconfig                         |    2 +
 drivers/crypto/ccp/ccp-dev.c                       |    3 -
 drivers/crypto/ccp/psp-dev.c                       |   23 +-
 drivers/crypto/ccp/sev-dev.c                       |  634 ++++-
 drivers/crypto/ccp/sev-dev.h                       |    4 +
 drivers/crypto/ccp/sfs.c                           |    5 +-
 drivers/crypto/chelsio/chcr_algo.c                 |   38 +-
 drivers/crypto/chelsio/chcr_core.c                 |    6 +-
 drivers/crypto/dwc-spacc/Kconfig                   |   64 +
 drivers/crypto/dwc-spacc/Makefile                  |    7 +
 drivers/crypto/dwc-spacc/spacc_ahash.c             |  806 ++++++
 drivers/crypto/dwc-spacc/spacc_core.c              | 2407 ++++++++++++++++++
 drivers/crypto/dwc-spacc/spacc_core.h              |  861 +++++++
 drivers/crypto/dwc-spacc/spacc_device.c            |  340 +++
 drivers/crypto/dwc-spacc/spacc_device.h            |  178 ++
 drivers/crypto/dwc-spacc/spacc_hal.c               |  349 +++
 drivers/crypto/dwc-spacc/spacc_hal.h               |  113 +
 drivers/crypto/dwc-spacc/spacc_interrupt.c         |  365 +++
 drivers/crypto/dwc-spacc/spacc_manager.c           |  641 +++++
 drivers/crypto/gemini/sl3516-ce-core.c             |    1 -
 drivers/crypto/geode-aes.c                         |  436 ----
 drivers/crypto/geode-aes.h                         |   58 -
 drivers/crypto/hifn_795x.c                         | 2560 --------------------
 drivers/crypto/hisilicon/hpre/hpre_crypto.c        |  197 +-
 drivers/crypto/img-hash.c                          |    3 +-
 drivers/crypto/inside-secure/eip93/eip93-aead.c    |    4 +-
 drivers/crypto/inside-secure/eip93/eip93-cipher.c  |    4 +-
 drivers/crypto/inside-secure/safexcel_cipher.c     |    7 +-
 drivers/crypto/inside-secure/safexcel_hash.c       |   13 +-
 drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c        |    7 +-
 .../crypto/intel/keembay/keembay-ocs-aes-core.c    |    3 +-
 drivers/crypto/intel/keembay/keembay-ocs-ecc.c     |    7 +-
 drivers/crypto/intel/keembay/ocs-hcu.c             |    5 +-
 .../crypto/intel/qat/qat_420xx/adf_420xx_hw_data.c |   59 +-
 .../crypto/intel/qat/qat_420xx/adf_420xx_hw_data.h |    6 +
 .../crypto/intel/qat/qat_6xxx/adf_6xxx_hw_data.c   |   38 +-
 .../crypto/intel/qat/qat_6xxx/adf_6xxx_hw_data.h   |    1 +
 .../crypto/intel/qat/qat_common/adf_accel_engine.c |   26 +-
 .../crypto/intel/qat/qat_common/adf_cfg_services.c |    3 +
 .../crypto/intel/qat/qat_common/adf_cfg_services.h |    1 +
 .../crypto/intel/qat/qat_common/adf_common_drv.h   |    2 +-
 drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c  |   16 +-
 drivers/crypto/intel/qat/qat_common/adf_gen6_tl.c  |   24 +-
 drivers/crypto/intel/qat/qat_common/adf_init.c     |    8 +-
 drivers/crypto/intel/qat/qat_common/adf_rl.c       |   15 +-
 drivers/crypto/intel/qat/qat_common/adf_rl.h       |    1 +
 drivers/crypto/intel/qat/qat_common/adf_rl_admin.c |    1 +
 .../crypto/intel/qat/qat_common/adf_telemetry.c    |   14 +-
 .../crypto/intel/qat/qat_common/adf_telemetry.h    |    2 +-
 .../crypto/intel/qat/qat_common/adf_transport.c    |    4 +
 drivers/crypto/intel/qat/qat_common/qat_algs.c     |   33 +-
 .../crypto/intel/qat/qat_common/qat_asym_algs.c    |    8 +
 .../crypto/intel/qat/qat_common/qat_compression.c  |    2 +-
 drivers/crypto/intel/qat/qat_common/qat_uclo.c     |    1 +
 drivers/crypto/marvell/Kconfig                     |    3 +
 drivers/crypto/marvell/cesa/cesa.c                 |   19 +-
 drivers/crypto/marvell/cesa/cesa.h                 |   14 +
 drivers/crypto/marvell/cesa/cipher.c               |    8 +-
 drivers/crypto/marvell/cesa/hash.c                 |  187 +-
 drivers/crypto/marvell/octeontx/otx_cptvf_algs.c   |    1 -
 drivers/crypto/marvell/octeontx/otx_cptvf_algs.h   |    2 +-
 drivers/crypto/marvell/octeontx2/cn10k_cpt.c       |    4 +-
 drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c |   17 +-
 drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.h |    2 +-
 drivers/crypto/mxs-dcp.c                           |   41 +-
 drivers/crypto/nx/nx-842.c                         |   10 +-
 drivers/crypto/omap-aes.c                          |   16 +-
 drivers/crypto/omap-des.c                          |    5 +-
 drivers/crypto/omap-sham.c                         |    3 +-
 drivers/crypto/padlock-sha.c                       |  395 ---
 drivers/crypto/qce/aead.c                          |   60 +-
 drivers/crypto/qce/cipher.h                        |    1 +
 drivers/crypto/qce/common.h                        |    1 -
 drivers/crypto/qce/core.c                          |  132 +-
 drivers/crypto/qce/core.h                          |    5 +-
 drivers/crypto/qce/dma.c                           |   11 +-
 drivers/crypto/qce/sha.c                           |   81 +-
 drivers/crypto/qce/skcipher.c                      |   55 +-
 drivers/crypto/rockchip/rk3288_crypto.c            |   23 +-
 drivers/crypto/rockchip/rk3288_crypto_ahash.c      |    2 +-
 drivers/crypto/rockchip/rk3288_crypto_skcipher.c   |    8 +-
 drivers/crypto/s5p-sss.c                           |   27 +-
 drivers/crypto/sa2ul.c                             |   56 +-
 drivers/crypto/sa2ul.h                             |   53 -
 drivers/crypto/sahara.c                            |    4 +-
 drivers/crypto/starfive/jh7110-aes.c               |    3 +-
 drivers/crypto/starfive/jh7110-hash.c              |    3 +-
 drivers/crypto/stm32/Kconfig                       |    2 +
 drivers/crypto/stm32/stm32-cryp.c                  |   85 +-
 drivers/crypto/stm32/stm32-hash.c                  |    3 +-
 drivers/crypto/talitos.c                           |  105 +-
 drivers/crypto/tegra/tegra-se-aes.c                |    8 +-
 drivers/crypto/tegra/tegra-se-hash.c               |    2 +-
 drivers/crypto/ti/dthev2-aes.c                     |  387 +--
 drivers/crypto/ti/dthev2-common.c                  |   86 +-
 drivers/crypto/ti/dthev2-common.h                  |   66 +-
 .../crypto/virtio/virtio_crypto_skcipher_algs.c    |    2 +
 drivers/cxl/core/memdev.c                          |    4 +-
 drivers/firmware/microchip/mpfs-auto-update.c      |    2 +-
 drivers/fpga/intel-m10-bmc-sec-update.c            |    4 +-
 drivers/greybus/gb-beagleplay.c                    |    2 +-
 drivers/iio/frequency/ad9910.c                     |    2 +-
 drivers/media/i2c/thp7312.c                        |    2 +-
 drivers/net/pse-pd/pd692x0.c                       |    4 +-
 drivers/soc/qcom/Kconfig                           |   12 +
 drivers/soc/qcom/Makefile                          |    1 +
 drivers/soc/qcom/qce-core.c                        |  121 +
 drivers/virt/coco/tdx-host/tdx-host.c              |    4 +-
 include/crypto/arc4.h                              |    3 +-
 include/crypto/blowfish.h                          |   24 -
 include/crypto/chacha.h                            |   25 +
 include/crypto/cryptd.h                            |   39 -
 include/crypto/dh.h                                |   15 +
 include/crypto/if_alg.h                            |   15 +-
 include/crypto/internal/rng.h                      |   40 -
 include/crypto/internal/simd.h                     |    9 -
 include/crypto/rng.h                               |  194 +-
 include/linux/crypto.h                             |    3 +-
 include/linux/fips.h                               |    7 +
 include/linux/firmware.h                           |   15 +-
 include/linux/psp-sev.h                            |   19 +
 include/linux/rhashtable-types.h                   |   11 +-
 include/linux/rhashtable.h                         |   13 +-
 include/uapi/linux/cryptouser.h                    |    3 +-
 lib/crypto/chacha20poly1305.c                      |   21 +-
 lib/lzo/lzo1x_compress.c                           |    1 +
 lib/test_firmware.c                                |    3 +-
 tools/crypto/tcrypt/tcrypt_speed_compare.py        |   13 +-
 278 files changed, 12390 insertions(+), 8226 deletions(-)
 delete mode 100644 Documentation/crypto/api-rng.rst
 create mode 100644 Documentation/devicetree/bindings/crypto/snps,dwc-spacc.yaml
 delete mode 100644 arch/x86/crypto/blowfish-x86_64-asm_64.S
 delete mode 100644 arch/x86/crypto/blowfish_glue.c
 delete mode 100644 crypto/arc4.c
 create mode 100644 crypto/asymmetric_keys/x509_parser_test.c
 delete mode 100644 crypto/blowfish_common.c
 create mode 100644 crypto/drbg-testvecs.h
 create mode 100644 crypto/drbg.h
 create mode 100644 crypto/ecc_test.c
 create mode 100644 crypto/jitterentropy-kcapi.h
 delete mode 100644 crypto/rng.c
 delete mode 100644 crypto/simd.c
 delete mode 100644 drivers/char/hw_random/ixp4xx-rng.c
 create mode 100644 drivers/crypto/dwc-spacc/Kconfig
 create mode 100644 drivers/crypto/dwc-spacc/Makefile
 create mode 100644 drivers/crypto/dwc-spacc/spacc_ahash.c
 create mode 100644 drivers/crypto/dwc-spacc/spacc_core.c
 create mode 100644 drivers/crypto/dwc-spacc/spacc_core.h
 create mode 100644 drivers/crypto/dwc-spacc/spacc_device.c
 create mode 100644 drivers/crypto/dwc-spacc/spacc_device.h
 create mode 100644 drivers/crypto/dwc-spacc/spacc_hal.c
 create mode 100644 drivers/crypto/dwc-spacc/spacc_hal.h
 create mode 100644 drivers/crypto/dwc-spacc/spacc_interrupt.c
 create mode 100644 drivers/crypto/dwc-spacc/spacc_manager.c
 delete mode 100644 drivers/crypto/geode-aes.c
 delete mode 100644 drivers/crypto/geode-aes.h
 delete mode 100644 drivers/crypto/hifn_795x.c
 delete mode 100644 drivers/crypto/padlock-sha.c
 create mode 100644 drivers/soc/qcom/qce-core.c
 delete mode 100644 include/crypto/blowfish.h
 delete mode 100644 include/crypto/cryptd.h
 delete mode 100644 include/crypto/internal/rng.h

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
