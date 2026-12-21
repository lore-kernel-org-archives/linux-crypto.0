Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838790;
	b=EwuuGED6witfh1gitY5Sqa79KLcKYVX+QAfwmLcMaYBFKql7CUcO2WJGSjtvynwmY5oO
	 DSP7B54M33hUXrLR7+UaTsEFssR5c4y0pt7s2NJkWUS30Oqp48VLuctUAAx9INniAKJcl
	 ApeS4a2hdohHRnNim9ggMHZu/dR0lLA7b/pLWrMznqYWPtp+2iOxNSV4+A75gHSrVauM+
	 56m+T0BbsIA46dMayeQ/d6UZg7pQmw92otrSA/RB61G26ATJDHB82jYrGtcgXoLgDhGli
	 i4TYY+BPzZgynFJNdsaNV4LbvbSDegDHrbkUiaYoXgKOKf0+O1PQoJ+S/lE6CtVQjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KWLKgueENUdeXU6/AYMHEfogXmuK2O8Ik9mpRhTo3es=;
	b=QutBiAdodqCCK+2Ac9Hf5+m/HXLmI5wLk73bPGYp4JHM9q+SLWuv61AhfBklTCGeAMJp
	 E0Lv/v3zlpFRLyNW62TOcU2GDRzmd2foZHW+b7JUKN3jsPF3ZoTA8Ti0/03yUji5bN6hI
	 dRzRpVoxggLrdROxOFg2JZKR62h97ffVE4HPqINgq1RrQIJNGnIRArpXeSf09hhMsDh4J
	 J8uaItCvArVjo9SnsGpTFo5fvJe8ISuqf+XBLs7WW+z22W+D1i9QxoGYVDyhBP/b1f2j6
	 Nz7rP3d/82UqV0XDY3CBNhIkifNaQTVOv7EzevlpT9khFqFPf+Fm29wnXTifLsNjGZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3cbtwS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9246D606A685;
	Mon, 21 Dec 2026 07:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3cbtwS0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A51A21F000DA;
	Mon, 21 Dec 2026 07:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838790;
	bh=KWLKgueENUdeXU6/AYMHEfogXmuK2O8Ik9mpRhTo3es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3cbtwS0RTHEhMP0yH2HoVMmC+mMSC9YSzW2HPTO/Xi7hFKlnG6MaWJ5YDXJ+yd8z
	 q/KMFRfHPNjJktL956kzVEByzJNzRA6K+/NsMfFVFn3P6uFdnT913+BiuVnJYAC+Pt
	 lfQSixfstvL8wkmtS68G0FW8HGg4CGSYzTleM+iMYxo8V62SLc/rKGO+Gu0N9IsMsN
	 NhiLcoVaXU+R0gJDVhONIgkaoupC5DoAKMOauR9fiSnKmcDPfD1Wu6YnDMRjpmV2Wa
	 S7w7/gWSrXgszIKoaahCNf6dAu39oluzEIOM8KmnSmUu1WQwpt7yN2de9eBa3aM5D1
	 MvUVEllOwZJwg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v4 17/17] MAINTAINERS: Add an entry for the TCG headers
Date: Mon, 21 Dec 2026 09:38:40 +0200
Message-ID: <20261221073841.3407880-18-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index af83382edde8..8bcefd6b885f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27981,6 +27981,16 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+M:	James Bottomley <James.Bottomley@HansenPartnership.com>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -29087,8 +29097,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3

